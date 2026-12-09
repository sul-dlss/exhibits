# frozen_string_literal: true

# Button component to view additional metadata
class MetadataButtonComponent < ViewComponent::Base
  def initialize(document:, exhibit:)
    @document = document
    @exhibit = exhibit
    super()
  end

  def render?
    # The metadata route is nested under an exhibit, so the button can't be shown
    # on the cross-exhibit catalog page (/catalog/:id), where there is no exhibit.
    @exhibit.present? && @document.dor_resource_type?
  end
end
