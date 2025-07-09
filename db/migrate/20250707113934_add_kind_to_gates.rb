class AddKindToGates < ActiveRecord::Migration[7.0]
  def change
    add_column :gates, :kind, :string
  end
end
