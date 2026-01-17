require_relative 'token'
require_relative 'constants'

class Lexer
  attr_accessor :text

  def initialize(text)
    @text = text
  end

  def self.lex!(text)
    new(text).lex
  end

  def lex
    tokens = []
    @text.split("\n").each_with_index do |line, idx|
      # tokens << { idx:, items: line.split }

      line.split.each_with_index do |item, index|
        tokens << create_token(idx, index, item)
      end
    end

    tokens
  end

  private

  def create_token(line_no, index, content)
    type, value = infer_type_and_value(content)

    Token.new(
      line_no,
      index,
      type,
      value,
      content
    )
  end

  def infer_type_and_value(content)
    return [:keyword, "k#{content.upcase}"] if Constants::KEYWORDS.include?(content)
    return [:binop, "bo#{content.upcase}"] if Constants::BINARY_OPERATORS.include?(content)
    return [:builtin, "b#{content.upcase}"] if Constants::BUILTINS.include?(content)

    return [:number, to_number(content)] if content.chars.first.match?(/[0-9]/)

    unreachable! "Unknown content type for value \"#{content}\""
    #    binding.pry
  end

  def to_number(item)
    if item.match?(/^[+-]?[0-9]+.[0-9]+$/)
      Float(item)
    elsif item.match?(/^[+-]?[0-9]+$/)
      Integer(item)
    else
      unreachable! "Invalid number \"#{x}\" detected."
    end
  end
end
