# frozen_string_literal: true

require 'pry'

require_relative 'src/utils'
require_relative 'src/lexer'
require_relative 'src/executor'

def main
  filename = ARGV.first || './examples/sixty_nine.stack'

  stack = []
  tokens = Lexer.lex!(File.readlines(filename))

  Executor.exec!(tokens, stack)
end

main
