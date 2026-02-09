# frozen_string_literal: true

RSpec.describe Challenge::BasketParser do
  describe ".parse" do
    it "parses a single line into quantity, description, unit_price" do
      result = described_class.parse("2 book at 12.49")
      expect(result).to eq([
        { quantity: 2, description: "book", unit_price: 12.49 }
      ])
    end

    it "parses multiple lines" do
      text = "1 music CD at 14.99\n1 chocolate bar at 0.85"
      result = described_class.parse(text)
      expect(result).to eq([
        { quantity: 1, description: "music CD", unit_price: 14.99 },
        { quantity: 1, description: "chocolate bar", unit_price: 0.85 }
      ])
    end

    it "strips surrounding whitespace and ignores blank lines" do
      text = "  1 book at 10.00  \n\n  2 pen at 1.00  "
      result = described_class.parse(text)
      expect(result.size).to eq(2)
      expect(result.first[:description]).to eq("book")
    end

    it "raises on invalid line format" do
      expect { described_class.parse("no numbers here") }.to raise_error(ArgumentError, /Invalid line/)
    end
  end
end
