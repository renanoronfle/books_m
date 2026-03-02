# frozen_string_literal: true

FactoryBot.define do
  factory :book do
    sequence(:name) { |n| "Book #{n}" }
    sequence(:isbn) { |n| "978-0-#{n.to_s.rjust(10, '0')}" }
  end
end
