# frozen_string_literal: true

module Warning
  module Processor
    def warn str, **kwargs
      super unless str.start_with?(*Gem.path) || (str.start_with? 'Addressable ')
    end
  end

  extend Processor
end
