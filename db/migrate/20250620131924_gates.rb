class CreateGates < ActiveRecord::Migration[7.0]
  def change
    create_table :gates do |t|
      t.string :address
      t.string :model
      t.string :device
      t.string :relay
      t.integer :building_id

      t.timestamps
    end
  end
end
