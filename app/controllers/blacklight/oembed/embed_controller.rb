# frozen_string_literal: true

# This unpleasantness allows us to include the upstream controller before overriding it
oembed_path = Gem::Specification.find_by_name('blacklight-oembed').full_gem_path
require_dependency File.join(oembed_path, 'app/controllers/blacklight/oembed/embed_controller')

module Blacklight
  module Oembed
    # Override the upstream EmbedController to handle providers that refuse to embed a resource
    class EmbedController
      # PURL responds with a 400 (raised as OEmbed::UnknownResponse) when a resource
      # is not embeddable (e.g. it is a collection or has restricted access).
      module HandleUnembeddableResources
        private

        def get_embed_content(*)
          super
        rescue OEmbed::UnknownResponse
          response.status = 400
          ''
        end
      end

      prepend HandleUnembeddableResources
    end
  end
end
