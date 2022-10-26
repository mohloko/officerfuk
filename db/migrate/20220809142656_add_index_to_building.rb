class AddIndexToBuilding < ActiveRecord::Migration[7.0]
  def change
     add_index :buildings, :id
  end
end
