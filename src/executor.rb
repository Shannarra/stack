require_relative 'operations/builtin'
require_relative 'operations/binary'

class Executor
  attr_accessor :tokens, :stack

  def initialize(tokens, stack)
    @tokens = tokens
    @stack = stack
  end

  def self.exec!(tokens, stack)
    new(tokens, stack).execute
  end

  def execute
    until tokens.empty?
      current = tokens.shift

      case current.type
      when :keyword
        handle_keyword(current)
      when :binop
        assert! stack.count >= 2, "Stack must have at least 2 parameters for #{current.type}"

        Operation::Binary.handle!(current, stack)
      when :builtin
        Operation::Builtin.handle!(current, stack)
      else
        unreachable!
      end
    end

    assert! stack.empty?, 'Stack was not cleared at EOF'
  end

  def handle_keyword(current)
    case current.repr
    when 'push'
      assert! tokens.any?, 'Push operation requires at least one argument!'

      arg = tokens.shift
      stack << arg.value
    when 'pop'
      assert! stack.count.nonzero?, 'Stack is empty'

      stack.pop
    else
      unreachable! "Keyword \"#{current.repr}\" not handled"
    end
  end
end
