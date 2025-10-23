# report.rb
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
