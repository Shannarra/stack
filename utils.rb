module Kernel
  def assert!(cond, msg = 'Assertion Failed')
    raise msg unless cond
  end

  def unreachable!(msg = 'This line should be unreachable')
    assert! false, msg
  end
end
