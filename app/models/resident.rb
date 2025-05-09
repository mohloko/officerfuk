class Resident < ApplicationRecord
  belongs_to :building
  has_many :cars, dependent: :destroy
  accepts_nested_attributes_for :cars

  has_many :orders, dependent: :destroy
  accepts_nested_attributes_for :orders

# default_scope { order("apartment ") }

#  @residents.order("apartment + 0 ASC")
end
