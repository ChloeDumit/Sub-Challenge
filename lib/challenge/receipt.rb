# frozen_string_literal: true

module Challenge
  class Receipt
    def self.process(basket_text)
      new(basket_text).to_s
    end

    def initialize(basket_text, parser: nil, calculator: nil)
      @parser = parser || BasketParser.new
      @calculator = calculator || TaxCalculator.new
      @basket_text = basket_text
    end

    def to_s
      [
        line_items.map(&:to_s),
        "Sales Taxes: #{format("%.2f", total_tax)}",
        "Total: #{format("%.2f", total_with_tax)}"
      ].flatten.join("\n")
    end

    def total_tax
      line_items.sum(&:tax)
    end

    def total_with_tax
      line_items.sum(&:total)
    end

    def line_items
      @line_items ||= build_line_items
    end

    private

    def build_line_items
      raw = @parser.parse(@basket_text)
      raw.map do |h|
        tax_per_unit = @calculator.tax_per_unit(h[:unit_price], h[:description])
        LineItem.new(
          quantity: h[:quantity],
          description: h[:description],
          unit_price: h[:unit_price],
          tax_per_unit: tax_per_unit
        )
      end
    end
  end
end
