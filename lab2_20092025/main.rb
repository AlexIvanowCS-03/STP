def split_cake(cake)
  rows = cake.size
  cols = cake[0].size

  # Збираємо координати всіх родзинок
  raisins = []
  cake.each_with_index do |row, i|
    row.chars.each_with_index do |cell, j|
      raisins << [i, j] if cell == 'o'
    end
  end

  n = raisins.size
  return [] if n < 2

  # Спроба горизонтального різання
  horizontal_splits = []
  last_row = 0
  raisins.each do |r_i, _|
    horizontal_splits << cake[last_row..r_i]
    last_row = r_i + 1
  end
  horizontal_splits << cake[last_row..-1] if last_row < rows

  # Якщо кількість шматків співпадає з кількістю родзинок
  if horizontal_splits.size == n
    # Вирівнюємо ширину шматків до найбільшої рядка
    max_width = cake.map(&:size).max
    horizontal_splits.map! do |piece|
      piece.map { |row| row.ljust(max_width, '.') }
    end
    return horizontal_splits
  end

  # Якщо горизонтально не вийшло — вертикальне різання
  vertical_splits = []
  last_col = 0
  raisins.each do |_, r_j|
    piece = cake.map { |row| row[last_col..r_j] }
    vertical_splits << piece
    last_col = r_j + 1
  end
  vertical_splits << cake.map { |row| row[last_col..-1] } if last_col < cols

  vertical_splits
end

# Приклад використання:
cake = [
  "........",
  "..o.....",
  "...o....",
  "........"
]

result = split_cake(cake)
result.each_with_index do |piece, idx|
  puts "Шматок #{idx+1}:"
  piece.each { |row| puts row }
  puts "---"
end
