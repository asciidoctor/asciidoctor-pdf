# frozen_string_literal: true

module Warning
  module Processor
    def warn str, **kwargs
      return if str.start_with?(*Gem.path)
      return super str if kwargs.empty?
      super
    end
  end

  extend Processor
end
