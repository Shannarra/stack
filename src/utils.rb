module Kernel
  def assert!(cond, msg = 'Assertion Failed')
    raise msg unless cond
  end

  def unreachable!(msg = 'This line should be unreachable')
    assert! false, msg
  end

  def numeric?(item)
    item.to_s.chars.first.match?(/[0-9]/)
  end

  def error!(msg)
    puts "[ERROR] #{msg}"
    exit(1)
  end
end
