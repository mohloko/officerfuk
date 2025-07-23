class Building < ApplicationRecord
  has_many :residents
  has_many :contacts , dependent: :destroy
  has_many :orders , dependent: :destroy
  has_many :gates
  has_many :visitors, dependent: :destroy
end
