class AddNameToGates < ActiveRecord::Migration[7.0]
  def change
    add_column :gates, :name, :string
  end
end
