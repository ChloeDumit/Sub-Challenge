# frozen_string_literal: true

RSpec.describe Challenge::TaxCalculator do
  subject(:calculator) { described_class.new }

  describe "#tax_per_unit" do
    it "returns 0 for exempt items (e.g. book)" do
      expect(calculator.tax_per_unit(12.49, "book")).to eq(0.0)
    end

    it "returns 0 for food items (e.g. apples)" do
      expect(calculator.tax_per_unit(1.00, "apples")).to eq(0.0)
      expect(calculator.tax_per_unit(2.50, "box of apples")).to eq(0.0)
    end

    it "applies 10% basic tax to non-exempt items" do
      # 14.99 * 0.10 = 1.499 -> round up to 1.50
      expect(calculator.tax_per_unit(14.99, "music CD")).to eq(1.50)
    end

    it "applies 5% import only for imported exempt items" do
      expect(calculator.tax_per_unit(10.00, "imported box of chocolates")).to eq(0.50)
    end

    it "applies 15% (10% + 5%) for imported non-exempt items" do
      # 47.50 * 0.15 = 7.125 -> round up to 7.15
      expect(calculator.tax_per_unit(47.50, "imported bottle of perfume")).to eq(7.15)
    end

    it "rounds up to nearest 0.05" do
      # 0.5625 -> 0.60
      expect(calculator.tax_per_unit(11.25, "imported box of chocolates")).to eq(0.60)
    end
  end
end
