require_relative 'base'

module Operation
  class Builtin < Base
    def error_on_unknown_operation
      error! "Unknown built-in operation \"#{token.repr}\" at #{token.line}:#{token.line_idx}"
    end

    def requires_numeric!(repr)
      item = stack.last
      error! "\"#{repr}\" requires a number. Got: #{item}" unless numeric?(item)
    end

    def print
      puts stack.last
    end

    def pprint
      item = stack.pop
      puts item
    end

    def round
      requires_numeric! 'round'

      stack.pop.round
    end
  end
end
