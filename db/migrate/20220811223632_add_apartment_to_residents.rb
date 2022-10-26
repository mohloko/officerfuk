class AddApartmentToResidents < ActiveRecord::Migration[7.0]
  def change
    add_column :residents, :apartment, :string
  end
end
