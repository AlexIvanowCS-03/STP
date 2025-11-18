class Ingredient
  attr_reader :name, :unit, :calories_per_unit

  BASE_UNITS = { g: :g, kg: :g, ml: :ml, l: :ml, pcs: :pcs }

  def initialize(name, unit, calories_per_unit)
    @name = name
    @unit = unit
    @calories_per_unit = calories_per_unit
  end

  # конвертація у базову одиницю
  def to_base(qty, unit)
    UnitConverter.convert(qty, unit, BASE_UNITS[unit])
  end
end