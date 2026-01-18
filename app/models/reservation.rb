class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  enum status: { pending: 0, confirmed: 1, cancelled: 2 }

  validate :valid_dates

  def valid_dates
    errors.add(:check_out, "must be after check_in") if check_out <= check_in
  end
end
