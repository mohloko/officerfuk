class Resident < ApplicationRecord
  belongs_to :building
  has_many :cars, dependent: :destroy
  accepts_nested_attributes_for :cars

  #default_scope { order("apartment ") }

#  @residents.order("apartment + 0 ASC")
end
