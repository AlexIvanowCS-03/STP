class Planner
  def self.plan(recipes, pantry, price_list)
    need_total = {}

    recipes.each do |recipe|
      recipe.need.each do |name, qty|
        need_total[name] = (need_total[name] || 0) + qty
      end
    end

    puts "Планування:"
    total_calories = 0
    total_cost = 0

    need_total.each do |name, qty_needed|
      qty_have = pantry.available_for(name)
      deficit = [qty_needed - qty_have, 0].max
      puts "#{name}: потрібно #{qty_needed.round(2)} / є #{qty_have.round(2)} / дефіцит #{deficit.round(2)}"

      # Ціна і калорії
      price = price_list[name][:price] * qty_needed
      calories = price_list[name][:calories] * qty_needed
      total_cost += price
      total_calories += calories
    end

    puts "Загальні калорії: #{total_calories.round(2)}"
    puts "Загальна вартість: #{total_cost.round(2)}"
  end
end