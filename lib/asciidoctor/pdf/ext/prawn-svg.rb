# frozen_string_literal: true

# suppress messages from prawn-svg and its dependencies
if Warning.respond_to? :[]
  [Warning[:deprecated], Warning[:experimental]].tap do |deprecated, experimental|
    Warning[:deprecated] = Warning[:experimental] = false
    require 'prawn-svg'
  ensure
    Warning[:deprecated] = deprecated
    Warning[:experimental] = experimental
  end
else
  require 'prawn-svg'
end
require_relative 'prawn-svg/calculators/document_sizing'
require_relative 'prawn-svg/loaders/file'
require_relative 'prawn-svg/url_loader'
# NOTE: disable system fonts since they're non-portable
Prawn::SVG::FontRegistry.font_path.clear
