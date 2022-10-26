class AddLocalToResident < ActiveRecord::Migration[7.0]
  def change
    add_column :residents, :local, :string
  end
end
