# frozen_string_literal: true

RSpec.describe Challenge::LineItem do
  describe "#total and #tax" do
    it "computes total and tax from quantity, unit_price, and tax_per_unit" do
      item = described_class.new(
        quantity: 2,
        description: "book",
        unit_price: 12.49,
        tax_per_unit: 0.0
      )
      expect(item.total).to eq(24.98)
      expect(item.tax).to eq(0.0)
    end

    it "rounds total to 2 decimals and derives tax" do
      item = described_class.new(
        quantity: 1,
        description: "music CD",
        unit_price: 14.99,
        tax_per_unit: 1.50
      )
      expect(item.total).to eq(16.49)
      expect(item.tax).to eq(1.50)
    end
  end

  describe "#to_s" do
    it "formats as quantity description: total" do
      item = described_class.new(
        quantity: 3,
        description: "imported boxes of chocolates",
        unit_price: 11.25,
        tax_per_unit: 0.60
      )
      expect(item.to_s).to eq("3 imported boxes of chocolates: 35.55")
    end
  end
end
