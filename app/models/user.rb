class User < ApplicationRecord
  has_many :reservations, dependent: :restrict_with_exception

  validates :name, presence: true
  validates :email, presence: true
  validates :email, uniqueness: true
  paginates_per 10
end
