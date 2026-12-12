# frozen_string_literal: true

Prawn::SVG::UrlLoader.prepend (Module.new do
  def initialize cache: {}, file_requests: false, web_requests: false
    @cache = cache ? (Hash === cache ? cache : {}) : false
    @failures = {}
    loaders = []
    loaders << Prawn::SVG::Loaders::Data.new
    loaders << (Prawn::SVG::Loaders::File.new file_requests) if file_requests
    loaders << (Prawn::SVG::Loaders::Web.new web_requests) if web_requests
    @loaders = loaders
  end
end)
