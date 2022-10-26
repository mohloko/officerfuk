class Resident < ApplicationRecord
  belongs_to :building
  has_many :cars
  accepts_nested_attributes_for :cars
end
