# main.rb
require_relative 'file_batch_enumerator'
require_relative 'report'
require_relative 'formatters/text_formatter'
require_relative 'formatters/markdown_formatter'
require_relative 'formatters/html_formatter'

# --- Пример FileBatchEnumerator ---
puts "Чтение файла батчами:"
enumerator = FileBatchEnumerator.new("big_file.txt", 3)
enumerator.each do |batch|
  p batch
end

# --- Примеры Report с разными стратегиями ---
puts "\nОтчеты с разными форматами:"
text_report = Report.new("Отчет", "Это содержимое отчета", TextFormatter.new)
puts text_report.display

md_report = Report.new("Отчет", "Это содержимое отчета", MarkdownFormatter.new)
puts md_report.display

html_report = Report.new("Отчет", "Это содержимое отчета", HTMLFormatter.new)
puts html_report.display
