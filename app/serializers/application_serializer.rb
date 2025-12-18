class ApplicationSerializer
  def initialize(data)
    @data = data
  end

  private attr_reader :data

  def to_hash
    raise NotImplementedError
  end

  def self.render(resource)
    if resource.respond_to?(:to_ary)
      resource.map do |obj|
        serialized =  new(obj)
        serialized.to_hash
      end
    else
      new(resource).to_hash
    end
  end
end
