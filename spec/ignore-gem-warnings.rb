# frozen_string_literal: true

module Warning
  module Processor
    def warn str, **opts
      super unless str.start_with?(*Gem.path)
    end
  end

  extend Processor
end
