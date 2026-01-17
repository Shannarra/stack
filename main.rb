# frozen_string_literal: true

require 'pry'

require_relative 'utils'
require_relative 'lexer'
require_relative 'executor'

def main
  filename = ARGV.first || './examples/sixty_nine.stack'

  stack = []
  tokens = Lexer.lex!(File.readlines(filename))

  Executor.exec!(tokens, stack)
end

main
