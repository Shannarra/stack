class Token
  attr_accessor :line, :line_idx, :type, :value, :repr

  def initialize(line, line_idx, type, value, repr = value)
    @line = line
    @line_idx = line_idx
    @type = type
    @value = value
    @repr = repr
  end

  def to_s
    "Token[#{type}](#{line}:#{line_idx}) = #{repr} (#{value})"
  end
end
