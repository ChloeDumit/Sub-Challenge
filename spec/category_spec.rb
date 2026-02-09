# frozen_string_literal: true

RSpec.describe Challenge::Category do
  describe ".exempt?" do
    it "returns true for books" do
      expect(described_class.exempt?("book")).to be true
      expect(described_class.exempt?("2 books at 10.00")).to be true
    end

    it "returns true for food (chocolate, apples, etc.)" do
      expect(described_class.exempt?("chocolate bar")).to be true
      expect(described_class.exempt?("box of chocolates")).to be true
      expect(described_class.exempt?("apples")).to be true
      expect(described_class.exempt?("1 apple at 0.50")).to be true
      expect(described_class.exempt?("imported bananas")).to be true
      expect(described_class.exempt?("oranges")).to be true
    end

    it "returns true for medical" do
      expect(described_class.exempt?("packet of headache pills")).to be true
      expect(described_class.exempt?("medicine")).to be true
    end

    it "returns false for non-exempt items" do
      expect(described_class.exempt?("music CD")).to be false
      expect(described_class.exempt?("bottle of perfume")).to be false
    end
  end

  describe ".for" do
    it "returns :book for books" do
      expect(described_class.for("book")).to eq(:book)
    end

    it "returns :food for food items" do
      expect(described_class.for("apples")).to eq(:food)
      expect(described_class.for("chocolate bar")).to eq(:food)
      expect(described_class.for("imported bananas")).to eq(:food)
    end

    it "returns :medical for medical items" do
      expect(described_class.for("headache pills")).to eq(:medical)
    end

    it "returns :other for taxable items" do
      expect(described_class.for("perfume")).to eq(:other)
      expect(described_class.for("music CD")).to eq(:other)
    end
  end
end
