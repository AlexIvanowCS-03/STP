def word_stats(text)
  words = text.split

  word_count = words.size
  longest_word = words.max_by(&:length)
  unique_count = words.map(&:downcase).uniq.size

  return word_count, longest_word, unique_count
end

print "Введи текст: "
text = gets.chomp

count, longest, unique = word_stats(text)

puts "#{count} слов(а), самое длинное: #{longest}, уникальных: #{unique}"
