# frozen_string_literal: true

FactoryBot.define do
  factory :reservation do
    association :user
    association :book
    status { "pending" }
  end
end
