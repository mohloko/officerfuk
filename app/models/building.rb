class Building < ApplicationRecord
  has_many :residents
  has_many :contacts , dependent: :destroy
  has_many :orders , dependent: :destroy
end
