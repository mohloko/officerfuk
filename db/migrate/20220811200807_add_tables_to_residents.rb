class AddTablesToResidents < ActiveRecord::Migration[7.0]
  def change
    add_column :residents, :mobile, :string
    add_column :residents, :type, :string
  end
end
