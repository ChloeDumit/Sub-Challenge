# frozen_string_literal: true

module Challenge
  # Parses lines like "2 book at 12.49" into hashes.
  class BasketParser
    LINE_REGEX = /\A(\d+)\s+(.+)\s+at\s+([\d.]+)\z/

    def self.parse(text)
      new.parse(text)
    end

    def parse(text)
      lines = text.to_s.strip.split("\n").map(&:strip).reject(&:empty?)
      lines.map { |line| parse_line(line) }
    end

    private

    def parse_line(line)
      m = line.match(LINE_REGEX)
      raise ArgumentError, "Invalid line: #{line.inspect}" unless m

      { quantity: m[1].to_i, description: m[2].strip, unit_price: m[3].to_f }
    end
  end
end
