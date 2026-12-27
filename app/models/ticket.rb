class Ticket < ApplicationRecord
  belongs_to :room

  validates :title, presence: true
  validates :description, presence: true
  validates :status, presence: true
end
