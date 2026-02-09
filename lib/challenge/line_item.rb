# frozen_string_literal: true

module Challenge
  class LineItem
    attr_reader :quantity, :description, :unit_price, :tax, :total

    def initialize(quantity:, description:, unit_price:, tax_per_unit:)
      @quantity = quantity
      @description = description
      @unit_price = unit_price
      @total = (quantity * (unit_price + tax_per_unit)).round(2)
      @tax = (@total - (quantity * unit_price).round(2)).round(2)
    end

    def to_s
      "#{quantity} #{description}: #{format("%.2f", total)}"
    end
  end
end
