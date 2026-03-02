class Book < ApplicationRecord
  has_many :reservations, dependent: :restrict_with_exception

  paginates_per 10

  validates :name, presence: true
  validates :isbn, presence: true
  validates :isbn, uniqueness: true
end
