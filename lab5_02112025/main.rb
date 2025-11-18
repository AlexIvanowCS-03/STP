# Лямбда для прикладу
sum3 = ->(a, b, c) { a + b + c }

# Функція curry3
def curry3(proc_or_lambda)
  # Внутрішній рекурсивний метод, що збирає аргументи
  ->(*args_so_far) do
    if args_so_far.size > 3
      raise ArgumentError, "забагато аргументів"
    elsif args_so_far.size == 3
      proc_or_lambda.call(*args_so_far)
    else
      # Повертаємо lambda, яка додає нові аргументи
      ->(*new_args) { curry3(proc_or_lambda).call(*(args_so_far + new_args)) }
    end
  end
end

# Приклади використання
cur = curry3(sum3)

puts cur.call(1).call(2).call(3)       # => 6
puts cur.call(1, 2).call(3)            # => 6
puts cur.call(1).call(2, 3)            # => 6
p cur.call()                           # => lambda, чекає аргументи
puts cur.call(1, 2, 3)                 # => 6

# Інший приклад
f = ->(a, b, c) { "#{a}-#{b}-#{c}" }
cF = curry3(f)
puts cF.call('A').call('B', 'C')       # => "A-B-C"

# Перевірка на забагато аргументів
begin
  cur.call(1, 2, 3, 4)
rescue ArgumentError => e
  puts e.message                        # => "забагато аргументів"
end
