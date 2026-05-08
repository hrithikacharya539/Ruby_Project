class Book < ApplicationRecord
  validates :title, presence: true
  validates :author, presence: true

  # Default availability = true
  after_initialize :set_defaults, unless: :persisted?

  def set_defaults
    self.available = true if self.available.nil?
  end
end
