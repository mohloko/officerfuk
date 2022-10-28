class Resident < ApplicationRecord
  belongs_to :building
  has_many :cars, dependent: :destroy
  accepts_nested_attributes_for :cars
end
