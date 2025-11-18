class Recipe
  attr_reader :name, :steps, :items

  def initialize(name, steps=[], items=[])
    @name = name
    @steps = steps
    @items = items # [{ingredient: Ingredient, qty: , unit: }]
  end

  # Потреба у базових одиницях
  def need
    result = {}
    @items.each do |item|
      ing = item[:ingredient]
      base_qty = ing.to_base(item[:qty], item[:unit])
      result[ing.name] = (result[ing.name] || 0) + base_qty
    end
    result
  end

  # Калорії всього рецепта
  def total_calories
    @items.sum do |item|
      ing = item[:ingredient]
      qty = ing.to_base(item[:qty], item[:unit])
      qty * ing.calories_per_unit
    end
  end
end