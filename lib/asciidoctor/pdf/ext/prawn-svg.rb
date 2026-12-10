# frozen_string_literal: true

# suppress warning about deprecated features or support from dependencies
if (Warning.respond_to? :[]) && Warning[:deprecated]
  Warning[:deprecated] = false
  require 'prawn-svg'
  Warning[:deprecated] = true
else
  require 'prawn-svg'
end
require_relative 'prawn-svg/calculators/document_sizing'
require_relative 'prawn-svg/elements/image'
require_relative 'prawn-svg/elements/use'
require_relative 'prawn-svg/loaders/data'
require_relative 'prawn-svg/loaders/file'
require_relative 'prawn-svg/loaders/web'
require_relative 'prawn-svg/url_loader'
# NOTE: disable system fonts since they're non-portable
Prawn::SVG::Interface.font_path.clear
