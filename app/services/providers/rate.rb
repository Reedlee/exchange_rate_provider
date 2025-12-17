module Providers
  class Rate
    include RateFields

    attr_reader(*RateFields::REQUIRED_FIELDS)

    def initialize(**attrs)
      RateFields::REQUIRED_FIELDS.each do |field|
        value = attrs.fetch(field) do
          raise ArgumentError, "#{field} is required"
        end
        raise ArgumentError, "#{field} cannot be nil" if value.nil?
        instance_variable_set("@#{field}", value)
      end

      freeze
    end
  end
end
