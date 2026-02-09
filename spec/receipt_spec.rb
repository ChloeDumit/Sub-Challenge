# frozen_string_literal: true

RSpec.describe Challenge::Receipt do
  describe ".process" do
    it "produces the expected output for Input 1 (books, CD, chocolate bar)" do
      input = <<~TEXT.strip
        2 book at 12.49
        1 music CD at 14.99
        1 chocolate bar at 0.85
      TEXT
      expected = <<~TEXT.strip
        2 book: 24.98
        1 music CD: 16.49
        1 chocolate bar: 0.85
        Sales Taxes: 1.50
        Total: 42.32
      TEXT
      expect(Challenge::Receipt.process(input)).to eq(expected)
    end

    it "produces the expected output for Input 2 (imported chocolates and perfume)" do
      input = <<~TEXT.strip
        1 imported box of chocolates at 10.00
        1 imported bottle of perfume at 47.50
      TEXT
      expected = <<~TEXT.strip
        1 imported box of chocolates: 10.50
        1 imported bottle of perfume: 54.65
        Sales Taxes: 7.65
        Total: 65.15
      TEXT
      expect(Challenge::Receipt.process(input)).to eq(expected)
    end

    it "produces the expected output for Input 3 (mixed items and quantities)" do
      input = <<~TEXT.strip
        1 imported bottle of perfume at 27.99
        1 bottle of perfume at 18.99
        1 packet of headache pills at 9.75
        3 imported boxes of chocolates at 11.25
      TEXT
      expected = <<~TEXT.strip
        1 imported bottle of perfume: 32.19
        1 bottle of perfume: 20.89
        1 packet of headache pills: 9.75
        3 imported boxes of chocolates: 35.55
        Sales Taxes: 7.90
        Total: 98.38
      TEXT
      expect(Challenge::Receipt.process(input)).to eq(expected)
    end

    it "produces the expected output for Input 4 (single exempt, no import)" do
      expect(Challenge::Receipt.process(Challenge::TestBaskets::INPUT_4)).to eq(
        "1 book: 10.00\nSales Taxes: 0.00\nTotal: 10.00"
      )
    end

    it "produces the expected output for Input 5 (single taxable, no import)" do
      expect(Challenge::Receipt.process(Challenge::TestBaskets::INPUT_5)).to eq(
        "1 bottle of perfume: 11.00\nSales Taxes: 1.00\nTotal: 11.00"
      )
    end

    it "produces the expected output for Input 6 (single exempt, imported)" do
      expect(Challenge::Receipt.process(Challenge::TestBaskets::INPUT_6)).to eq(
        "1 imported book: 10.50\nSales Taxes: 0.50\nTotal: 10.50"
      )
    end

    it "produces the expected output for Input 7 (rounding up to 0.05)" do
      expect(Challenge::Receipt.process(Challenge::TestBaskets::INPUT_7)).to eq(
        "1 music CD: 11.06\nSales Taxes: 1.05\nTotal: 11.06"
      )
    end

    it "produces the expected output for Input 8 (food, not chocolate)" do
      expect(Challenge::Receipt.process(Challenge::TestBaskets::INPUT_8)).to eq(
        "2 apples: 2.00\nSales Taxes: 0.00\nTotal: 2.00"
      )
    end

    it "produces the expected output for Input 9 (multiple quantity with tax)" do
      expect(Challenge::Receipt.process(Challenge::TestBaskets::INPUT_9)).to eq(
        "3 music CD: 49.47\nSales Taxes: 4.50\nTotal: 49.47"
      )
    end

    it "produces the expected output for Input 10 (one of each scenario)" do
      expected = <<~TEXT.strip
        1 book: 5.00
        1 apple: 2.00
        1 packet of headache pills: 3.00
        1 music CD: 11.00
        1 imported book: 5.25
        1 imported bottle of perfume: 11.55
        Sales Taxes: 2.80
        Total: 37.80
      TEXT
      expect(Challenge::Receipt.process(Challenge::TestBaskets::INPUT_10)).to eq(expected)
    end
  end

  describe "rounding" do
    it "rounds tax up to the nearest 0.05" do
      # 1 CD at 14.99 -> 10% = 1.499, round up to 1.50
      input = "1 music CD at 14.99"
      receipt = Challenge::Receipt.new(input)
      expect(receipt.total_tax).to eq(1.50)
      expect(receipt.total_with_tax).to eq(16.49)
    end
  end

  describe "exempt categories" do
    it "applies no basic tax to food (e.g. apples)" do
      input = "2 apples at 1.00"
      expect(Challenge::Receipt.process(input)).to include("2.00", "Sales Taxes: 0.00")
    end

    it "applies no basic tax to books" do
      input = "1 book at 12.49"
      expect(Challenge::Receipt.process(input)).to include("12.49", "Sales Taxes: 0.00")
    end

    it "applies no basic tax to food (chocolate)" do
      input = "1 chocolate bar at 0.85"
      expect(Challenge::Receipt.process(input)).to include("0.85", "Sales Taxes: 0.00")
    end

    it "applies no basic tax to medical (pills)" do
      input = "1 packet of headache pills at 9.75"
      expect(Challenge::Receipt.process(input)).to include("9.75", "Sales Taxes: 0.00")
    end
  end

  describe "import duty" do
    it "applies 5% import tax to imported food" do
      input = "1 imported box of chocolates at 10.00"
      expect(Challenge::Receipt.process(input)).to include("10.50", "Sales Taxes: 0.50")
    end
  end
end
