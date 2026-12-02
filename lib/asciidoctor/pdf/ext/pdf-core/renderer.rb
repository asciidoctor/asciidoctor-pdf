# frozen_string_literal: true

PDF::Core::Renderer.prepend (Module.new do
  def add_content str
    if (str.end_with? ' Tc') && (str.include? 'e-') && /^(-?[0-9.]+e-[0-9]+) Tc\z/ =~ str
      num = sprintf '%0.15f', $1.to_f
      num = (num.sub %r/0+\z/, '').chomp '.' if (num.end_with? '0') && (num.include? '.')
      str = %(#{num} Tc)
    end
    super
  end
end) if Gem.win_platform?
