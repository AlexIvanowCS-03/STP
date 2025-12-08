class Factorial
  def calc(n)
    return 1 if n <= 1
    n * calc(n - 1)
  end
end

# Приклад використання
f = Factorial.new
puts f.calc(20)
