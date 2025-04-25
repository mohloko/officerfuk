class Building < ApplicationRecord
  has_many :residents
  has_many :contacts , dependent: :destroy
end
