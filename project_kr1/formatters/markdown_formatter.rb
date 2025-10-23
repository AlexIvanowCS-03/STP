# formatters/markdown_formatter.rb
class MarkdownFormatter
  def format(title, content)
    "# #{title}\n\n#{content}"
  end
end
