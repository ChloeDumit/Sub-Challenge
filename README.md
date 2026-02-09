# Challenge — Sales Tax Receipts

Prints receipt details for shopping baskets: item lines with price including tax, then sales taxes and total. No Rails—stdlib Ruby plus RSpec and Rake.

## Problem

- **Basic sales tax:** 10% on all goods, except **books**, **food**, and **medical** (exempt).
- **Import duty:** 5% on all **imported** goods (no exemptions).
- **Rounding:** For rate n% and price p, tax = (n×p/100) **rounded up to the nearest 0.05**.

**Input:** one line per item, `quantity description at unit_price` (e.g. `2 book at 12.49`).  
**Output:** one line per item with total price, then `Sales Taxes: X.XX`, then `Total: X.XX`.

## Design

Each piece has one job: parser (input text → hashes), tax rules (rate per description), calculator (sum rules + round), line item (one line + tax/total), receipt (orchestrate + format). That makes it easy to test (inject parser/calculator) and to extend: new tax = new rule class in `tax_rules/`; new input format = new parser returning the same hash shape.

Exempt categories (book, food, medical) come from `config/categories.json`. Edit that file to add or change keywords; no code change. Making it this way will allow faster refactoring to retrieve categories from an API or external service

## Setup

You need Ruby 3.3.5 (see `.tool-versions`) and Bundler. From the project root:

```bash
asdf install          # if you use asdf and Ruby isn’t installed yet
bundle install
bundle exec rspec     # check everything works
```

## Run

With no arguments, the app prints ten example baskets (the three from the problem plus seven more that cover single-item, rounding, food, quantity, and mixed scenarios):

```bash
bundle exec ruby bin/run
```

To use your own input: `bin/run path/to/basket.txt` or `bin/run -` to read from stdin. Each line must be `quantity description at unit_price`; blank lines are ignored.

**Tests:** `bundle exec rspec` or `rake`.

## Layout

- **config/categories.json** — Exempt category keywords (book, food, medical). Required.
- **lib/challenge/** — category, basket_parser, tax_rules, tax_calculator, line_item, receipt, test_baskets.
- **spec/** — One spec file per main class; receipt_spec covers the three full baskets.

## Assumptions

- Run from the project root so `lib` and `config` are found.
- No frameworks; only stdlib + RSpec/Rake.
- Categories must be in `config/categories.json` (no built-in fallback).
- “Imported” means the description contains the word `imported ` (with a trailing space).
# Sub-Challenge
