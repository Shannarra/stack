module Operation
  class Base
    attr_accessor :token, :stack

    def self.handle!(token, stack)
      result = new(token, stack).perform_operation
      stack << result unless result.nil?
    end

    def initialize(token, stack)
      @token = token
      @stack = stack
    end

    def perform_operation
      send(token.repr)
    rescue NoMethodError
      error_on_unknown_operation
    end

    def error_on_unknown_operation
      raise NotImplementedError
    end
  end
end
