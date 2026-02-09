# frozen_string_literal: true

module Challenge
  module TaxRules
    # 10% except book/food/medical.
    class BasicTaxRule
      RATE = 0.10

      def rate(description)
        Category.exempt?(description) ? 0.0 : RATE
      end
    end
  end
end
