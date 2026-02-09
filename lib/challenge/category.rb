# frozen_string_literal: true

module Challenge
  # Exempt categories (book, food, medical) from config/categories.json.
  module Category
    CONFIG_PATH = File.expand_path("../../config/categories.json", __dir__)

    def self.keywords_by_category
      @keywords_by_category ||= load_keywords
    end

    def self.exempt?(description)
      desc = description.downcase
      exempt_keywords.any? { |keyword| desc.include?(keyword) }
    end

    def self.for(description)
      desc = description.downcase
      keywords_by_category.each do |category, keywords|
        return category.to_sym if keywords.any? { |k| desc.include?(k) }
      end
      :other
    end

    def self.exempt_keywords
      @exempt_keywords ||= keywords_by_category.values.flatten.freeze
    end

    def self.load_keywords
      unless File.file?(CONFIG_PATH)
        raise Errno::ENOENT,
              "config/categories.json not found at #{CONFIG_PATH}"
      end

      require "json"
      data = JSON.parse(File.read(CONFIG_PATH))
      unless data.is_a?(Hash)
        raise ArgumentError, "config/categories.json must be a JSON object"
      end

      data.transform_values { |v| Array(v).map(&:to_s).freeze }.freeze
    end
  end
end
