# frozen_string_literal: true

##
# Blacklight::Document model mixin for advertising MODS XML through
# the Blacklight document extension framework. Requests for the MODS
# are redirected to PURL by CatalogController#additional_export_formats.
module ModsDocument
  def self.extended(document)
    ModsDocument.register_export_formats(document)
  end

  def self.register_export_formats(document)
    document.will_export_as(:mods)
  end

  def mods_url
    "#{format(Settings.purl.url, druid: self[:druid])}.mods"
  end
end
