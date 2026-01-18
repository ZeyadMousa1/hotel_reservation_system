class Hotel < ApplicationRecord
  has_many :rooms, dependet: :destroy

  validates :name, :location, presence: true
end
