class Pantry
  def initialize
    @items = {} # name => qty у базових одиницях
  end

  def add(name, qty, unit)
    base_qty = UnitConverter.convert(qty, unit, unit) # в базову одиницю
    @items[name] = (@items[name] || 0) + base_qty
  end

  def available_for(name)
    @items[name] || 0
  end
end