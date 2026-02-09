# frozen_string_literal: true

module Challenge
  # Sums rates from tax rules and rounds tax up to 0.05.
  class TaxCalculator
    DEFAULT_RULES = [
      TaxRules::BasicTaxRule.new,
      TaxRules::ImportDutyRule.new
    ].freeze

    def initialize(rules: DEFAULT_RULES)
      @rules = rules
    end

    def tax_per_unit(unit_price, description)
      combined_rate = @rules.sum { |rule| rule.rate(description) }
      raw_tax = unit_price * combined_rate
      round_up_to_05(raw_tax)
    end

    private

    def round_up_to_05(amount)
      (amount * 20).ceil / 20.0
    end
  end
end
