# frozen_string_literal: true

module Challenge
  module TaxRules
    # 5% on imported items.
    class ImportDutyRule
      RATE = 0.05

      def rate(description)
        description.to_s.downcase.include?("imported ") ? RATE : 0.0
      end
    end
  end
end
