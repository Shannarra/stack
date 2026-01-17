module Constants
  KEYWORDS = %w[
    push
    pop
  ].freeze

  BINARY_OPERATORS = %w[
    add
    sub
    mul
    div
  ].freeze

  BUILTINS = [
    'print',
    'pprint', # pop + print
    'round'
  ].freeze
end
