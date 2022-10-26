class AddBirthdateToResident < ActiveRecord::Migration[7.0]
  def change
    add_column :residents, :birthdate, :date
  end
end
