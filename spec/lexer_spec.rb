require 'spec_helper'

require_relative '../src/lexer'
require_relative '../src/executor'
require_relative '../src/utils'

RSpec.describe Lexer, type: :integration do
  describe '#lex!' do
    context 'when adding two numbers and printing' do
      context 'when using print and not clearing the stack' do
        let(:text) do
          <<~TEXT
            push 35
            push 34

            add
            print
          TEXT
        end

        it 'should create the correct tokens and RAISE an exception' do
          tokens = described_class.lex!(text.split("\n"))

          expect(tokens).to match_array(
            [
              have_attributes(line: 0, line_idx: 0, type: :keyword, value: 'kPUSH', repr: 'push'),
              have_attributes(line: 0, line_idx: 1, type: :number, value: 35, repr: '35'),
              have_attributes(line: 1, line_idx: 0, type: :keyword, value: 'kPUSH', repr: 'push'),
              have_attributes(line: 1, line_idx: 1, type: :number, value: 34, repr: '34'),
              have_attributes(line: 3, line_idx: 0, type: :binop, value: 'boADD', repr: 'add'),
              have_attributes(line: 4, line_idx: 0, type: :builtin, value: 'bPRINT', repr: 'print')
            ]
          )

          stack = []
          expect do
            Executor.exec!(tokens, stack)
          end.to raise_error('Stack was not cleared at EOF')

          expect(stack).not_to be_empty
          expect(stack.last).to eq 69
        end
      end

      context 'when using pprint and not clearing the stack' do
        let(:text) do
          <<~TEXT
            push 35
            push 34

            add
            pprint
          TEXT
        end

        it 'should create the correct tokens and print the correct result' do
          tokens = described_class.lex!(text.split("\n"))

          expect(tokens).to match_array(
            [
              have_attributes(line: 0, line_idx: 0, type: :keyword, value: 'kPUSH', repr: 'push'),
              have_attributes(line: 0, line_idx: 1, type: :number, value: 35, repr: '35'),
              have_attributes(line: 1, line_idx: 0, type: :keyword, value: 'kPUSH', repr: 'push'),
              have_attributes(line: 1, line_idx: 1, type: :number, value: 34, repr: '34'),
              have_attributes(line: 3, line_idx: 0, type: :binop, value: 'boADD', repr: 'add'),
              have_attributes(line: 4, line_idx: 0, type: :builtin, value: 'bPPRINT', repr: 'pprint')
            ]
          )

          stack = []
          expect do
            Executor.exec!(tokens, stack)
          end.to output("69\n").to_stdout

          expect(stack).to be_empty
        end
      end
    end
  end
end
