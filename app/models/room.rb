class Room < ApplicationRecord
  belongs_to :hotel
  has_many :reservations

  enum room_type: { single: 0, double: 1, suite: 2 }
  enum status: { available: 0, maintenance: 1 }

  validates :room_number, :price_per_neight, presence: true
end
