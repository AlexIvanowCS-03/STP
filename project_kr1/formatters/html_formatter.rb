# formatters/html_formatter.rb
class HTMLFormatter
  def format(title, content)
    "<h1>#{title}</h1><p>#{content}</p>"
  end
end
