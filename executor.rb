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
        handle_kwrd(current)
      when :binop
        assert! stack.count >= 2, "Stack must have at least 2 parameters for #{current.type}"

        handle_binop(current)
      when :builtin
        handle_builtin(current)
      else
        unreachable!
      end
    end

    assert! stack.empty?, 'Stack was not cleared at EOF'
  end

  def handle_kwrd(current)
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

  def handle_binop(current)
    case current.repr
    when 'add'
      args = stack.pop(2)

      stack << args.sum
    else
      unreachable!
    end
  end

  def handle_builtin(current)
    case current.repr
    when 'print'
      puts stack.last
    when 'pprint'
      puts stack.pop
    else
      unreachable! "Unknown built-in operation \"#{current.repr}\" at #{current.line}:#{current.line_idx}"
    end
  end
end
