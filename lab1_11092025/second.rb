def play_game
  number = rand(1..100)   # Комп'ютер загадує число
  attempts = 0            # Лічильник спроб

  puts "Я загадав число від 1 до 100. Спробуй вгадати!"

  loop do
    print "Введи число: "
    guess = gets.to_i      # Ввід користувача
    attempts += 1

    if guess < number
      puts "Більше!"
    elsif guess > number
      puts "Менше!"
    else
      puts "Вгадано! Число було #{number}."
      puts "Кількість спроб: #{attempts}"
      break
    end
  end
end

# Запуск гри:
play_game
