class Order < ApplicationRecord
  belongs_to :building
  scope :delivered, -> { where.not(delivered: nil) }
end
