# README.md

## Опис проєкту

Цей проєкт реалізує два основних компоненти на мові Ruby відповідно до завдання:

1. **FileBatchEnumerator**: Зовнішній ітератор для читання великих файлів партіями (батчами) по N рядків.
2. **Report**: Клас для створення звітів із підтримкою різних стратегій форматування (Text, Markdown, HTML) через об’єкти-стратегії.

Проєкт структуровано за принципами ООП, із чітким розподілом функціональності між класами та файлами. Кожен клас розміщено в окремому файлі, а форматери зібрано в папці `formatters`. Файл `main.rb` демонструє приклади використання обох компонентів.


## Структура проєкту

```
├── file_batch_enumerator.rb  # Реалізація ітератора для читання файлів
├── report.rb                 # Клас для створення звітів
├── formatters/              # Папка з форматерами
│   ├── text_formatter.rb    # Форматер для текстового формату
│   ├── markdown_formatter.rb # Форматер для Markdown
│   ├── html_formatter.rb    # Форматер для HTML
├── main.rb                  # Демонстрація роботи компонентів
└── README.md                # Документація проєкту
```


## Опис компонентів

### 1. FileBatchEnumerator

Клас `FileBatchEnumerator` реалізує зовнішній ітератор, який дозволяє читати великий файл партіями по N рядків. Він включає модуль `Enumerable`, що забезпечує підтримку методів ітерації, таких як `each`, `map`, `select` тощо.

#### Основні характеристики:
- **Ініціалізація**: Приймає шлях до файлу (`file_path`) та розмір партії (`batch_size`).
- **Ітерація**: Метод `each` повертає партії рядків (масиви), кожна з яких містить до `batch_size` рядків.
- **Обробка файлів**: Використовує `File.open` для ефективного читання файлу з мінімальним споживанням пам’яті.
- **Останній батч**: Якщо в кінці файлу залишилося менше рядків, ніж `batch_size`, повертається залишок.

#### Код:
```ruby
class FileBatchEnumerator
  include Enumerable

  def initialize(file_path, batch_size)
    @file_path = file_path
    @batch_size = batch_size
  end

  def each
    return enum_for(:each) unless block_given?

    File.open(@file_path, "r") do |file|
      batch = []
      file.each_line do |line|
        batch << line.chomp
        if batch.size == @batch_size
          yield batch
          batch = []
        end
      end
      yield batch unless batch.empty?
    end
  end
end
```

#### Використання:
```ruby
enumerator = FileBatchEnumerator.new("big_file.txt", 3)
enumerator.each do |batch|
  p batch # Виводить масив рядків (до 3 рядків у партії)
end
```


### 2. Report та стратегії форматування

Клас `Report` дозволяє створювати звіти з гнучким форматуванням завдяки шаблону проєктування "Стратегія". Форматування реалізовано через окремі класи-форматери: `TextFormatter`, `MarkdownFormatter` та `HTMLFormatter`.

#### Основні характеристики:
- **Report**: Зберігає заголовок (`title`), вміст (`content`) та об’єкт форматера (`formatter`). Метод `display` повертає відформатований звіт.
- **Форматери**:
  - `TextFormatter`: Простий текстовий формат із заголовком і вмістом, розділеними переносами рядків.
  - `MarkdownFormatter`: Формат Markdown із заголовком, позначеним `#`.
  - `HTMLFormatter`: HTML-формат із заголовком у тегу `<h1>` та вмістом у тегу `<p>`.

#### Код:

**report.rb**:
```ruby
class Report
  attr_accessor :title, :content, :formatter

  def initialize(title, content, formatter)
    @title = title
    @content = content
    @formatter = formatter
  end

  def display
    formatter.format(title, content)
  end
end
```

**formatters/text_formatter.rb**:
```ruby
class TextFormatter
  def format(title, content)
    "#{title}\n\n#{content}"
  end
end
```

**formatters/markdown_formatter.rb**:
```ruby
class MarkdownFormatter
  def format(title, content)
    "# #{title}\n\n#{content}"
  end
end
```

**formatters/html_formatter.rb**:
```ruby
class HTMLFormatter
  def format(title, content)
    "<h1>#{title}</h1><p>#{content}</p>"
  end
end
```

#### Використання:
```ruby
text_report = Report.new("Отчет", "Це вміст звіту", TextFormatter.new)
puts text_report.display

md_report = Report.new("Отчет", "Це вміст звіту", MarkdownFormatter.new)
puts md_report.display

html_report = Report.new("Отчет", "Це вміст звіту", HTMLFormatter.new)
puts html_report.display
```

---

## Демонстрація роботи

Файл `main.rb` демонструє використання обох компонентів:

```ruby
require_relative 'file_batch_enumerator'
require_relative 'report'
require_relative 'formatters/text_formatter'
require_relative 'formatters/markdown_formatter'
require_relative 'formatters/html_formatter'

# Демонстрація FileBatchEnumerator
puts "Чтение файла батчами:"
enumerator = FileBatchEnumerator.new("big_file.txt", 3)
enumerator.each do |batch|
  p batch
end

# Демонстрація Report
puts "\nОтчеты с разными форматами:"
text_report = Report.new("Отчет", "Це вміст звіту", TextFormatter.new)
puts text_report.display

md_report = Report.new("Отчет", "Це вміст звіту", MarkdownFormatter.new)
puts md_report.display

html_report = Report.new("Отчет", "Це вміст звіту", HTMLFormatter.new)
puts html_report.display
```


## Встановлення та запуск

1. Переконайтеся, що у вас встановлено Ruby (версія 2.7 або новіша).
2. Склонуйте репозиторій або скопіюйте файли до локальної директорії.
3. Створіть файл `big_file.txt` із довільним текстовим вмістом для тестування `FileBatchEnumerator`.
4. Запустіть програму, виконавши:
   ```bash
   ruby main.rb
   ```


## Висновки

- **FileBatchEnumerator** забезпечує ефективне читання великих файлів партіями, що зменшує споживання пам’яті та дозволяє обробляти файли будь-якого розміру.
- **Report** із шаблоном "Стратегія" забезпечує гнучке форматування звітів, дозволяючи легко додавати нові формати (наприклад, JSON, XML) без зміни основного класу.
- Проєкт відповідає принципам ООП: інкапсуляція, поліморфізм (через форматери) та модульність.
