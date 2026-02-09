# frozen_string_literal: true

module Challenge
  module TestBaskets
    INPUT_1 = <<~TEXT.strip
      2 book at 12.49
      1 music CD at 14.99
      1 chocolate bar at 0.85
    TEXT

    INPUT_2 = <<~TEXT.strip
      1 imported box of chocolates at 10.00
      1 imported bottle of perfume at 47.50
    TEXT

    INPUT_3 = <<~TEXT.strip
      1 imported bottle of perfume at 27.99
      1 bottle of perfume at 18.99
      1 packet of headache pills at 9.75
      3 imported boxes of chocolates at 11.25
    TEXT

    # Single exempt, no import
    INPUT_4 = "1 book at 10.00"

    # Single non-exempt, no import
    INPUT_5 = "1 bottle of perfume at 10.00"

    # Single exempt, imported (5% only)
    INPUT_6 = "1 imported book at 10.00"

    # Rounding: 10.01 * 10% = 1.001 → round up to 1.05
    INPUT_7 = "1 music CD at 10.01"

    # Food (apples), not chocolate
    INPUT_8 = "2 apples at 1.00"

    # Multiple quantity with basic tax
    INPUT_9 = "3 music CD at 14.99"

    # One of each: exempt domestic, exempt imported, taxable domestic, taxable imported
    INPUT_10 = <<~TEXT.strip
      1 book at 5.00
      1 apple at 2.00
      1 packet of headache pills at 3.00
      1 music CD at 10.00
      1 imported book at 5.00
      1 imported bottle of perfume at 10.00
    TEXT

    ALL = [
      INPUT_1, INPUT_2, INPUT_3,
      INPUT_4, INPUT_5, INPUT_6, INPUT_7, INPUT_8, INPUT_9, INPUT_10
    ].freeze
  end
end
