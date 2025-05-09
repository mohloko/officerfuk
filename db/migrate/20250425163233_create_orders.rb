class CreateOrders < ActiveRecord::Migration[7.0]
  def change
    create_table :orders do |t|
      t.string :name
      t.string :apartment
      t.string :recipient
      t.string :delivered
      t.string :mailbox
      t.integer :building_id
      t.integer :resident_id

      t.timestamps
    end
  end
end
