require_relative 'base'
require_relative '../utils'

module Operation
  class Binary < Base
    attr_accessor :args

    def initialize(token, stack)
      super

      @args = stack.pop(2)
    end

    def error_on_unknown_operation
      error! "Binary operation '#{token.repr}' not implemented"
    end

    def add
      args.sum
    end

    def mul
      args.reduce(&:*)
    end

    def sub
      args.reduce(&:-)
    end

    def div
      args.reduce(&:/)
    end
  end
end
