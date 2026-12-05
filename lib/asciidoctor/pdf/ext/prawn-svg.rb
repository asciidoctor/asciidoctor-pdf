# frozen_string_literal: true

# suppress warning about use of pattern matching in prawn-svg and warning from addressable about unsupported Ruby version
if (Gem::Version.new RUBY_VERSION) < (Gem::Version.new '3.3.0')
  warning_categories = [:deprecated, :experimental].select {|it| Warning[it] }
  warning_categories.each {|it| Warning[it] = false }
  require 'prawn-svg'
  warning_categories.each {|it| Warning[it] = true }
else
  require 'prawn-svg'
end
require_relative 'prawn-svg/calculators/document_sizing'
# NOTE: disable system fonts since they're non-portable
Prawn::SVG::FontRegistry.font_path.clear
