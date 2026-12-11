# frozen_string_literal: true

Prawn::SVG::Loaders::File.prepend (Module.new do
  def initialize file_requests
    if Hash === file_requests
      @jail_path = file_requests[:root]
      @root_path = file_requests[:base]
      file_requests = (File.method :binread).to_proc
    end
    super
  end

  def perform_request path
    path = File.join '.', path if path.start_with? '~'
    path = File.expand_path path, @root_path
    if @jail_path && !(path.start_with? %(#{@jail_path}#{File::SEPARATOR}))
      raise Prawn::SVG::UrlLoader::Error, %(file path points to location outside of jail #{@jail_path})
    end
    super
  end
end)
