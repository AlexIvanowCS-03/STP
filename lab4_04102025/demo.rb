require_relative 'ingredient'
require_relative 'unit_converter'
require_relative 'recipe'
require_relative 'pantry'
require_relative 'planner'

# Створюємо інгредієнти
flour  = Ingredient.new("борошно", :g, 3.64)
milk   = Ingredient.new("молоко", :ml, 0.06)
egg    = Ingredient.new("яйце", :pcs, 72)
pasta  = Ingredient.new("паста", :g, 3.5)
sauce  = Ingredient.new("соус", :ml, 0.2)
cheese = Ingredient.new("сир", :g, 4.0)

# Комора
pantry = Pantry.new
pantry.add("борошно", 1, :kg)
pantry.add("молоко", 0.5, :l)
pantry.add("яйце", 6, :pcs)
pantry.add("паста", 300, :g)
pantry.add("сир", 150, :g)

# Ціни та калорії
price_list = {
  "борошно" => {price: 0.02, calories: 3.64},
  "молоко"  => {price: 0.015, calories: 0.06},
  "яйце"    => {price: 6.0, calories: 72},
  "паста"   => {price: 0.03, calories: 3.5},
  "соус"    => {price: 0.025, calories: 0.2},
  "сир"     => {price: 0.08, calories: 4.0}
}

# Рецепти
omelet = Recipe.new("Омлет", [], [
  {ingredient: egg, qty: 3, unit: :pcs},
  {ingredient: milk, qty: 100, unit: :ml},
  {ingredient: flour, qty: 20, unit: :g}
])

pasta_recipe = Recipe.new("Паста", [], [
  {ingredient: pasta, qty: 200, unit: :g},
  {ingredient: sauce, qty: 150, unit: :ml},
  {ingredient: cheese, qty: 50, unit: :g}
])

Planner.plan([omelet, pasta_recipe], pantry, price_list)