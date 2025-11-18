class UnitConverter
  CONVERSIONS = {
    kg: 1000, g: 1,
    l: 1000, ml: 1,
    pcs: 1
  }

  def self.convert(qty, from_unit, to_unit)
    # Забороняємо маса ↔ об’єм
    if [:g, :kg].include?(from_unit) && [:ml, :l].include?(to_unit) ||
       [:ml, :l].include?(from_unit) && [:g, :kg].include?(to_unit)
      raise "Маса ↔ Об'єм заборонено"
    end

    # Конвертуємо в базову одиницю
    base_from = CONVERSIONS[from_unit]
    base_to   = CONVERSIONS[to_unit]
    raise "Невідомі одиниці" if base_from.nil? || base_to.nil?

    qty * base_from / base_to
  end
end
