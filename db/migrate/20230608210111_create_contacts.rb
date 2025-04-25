class CreateContacts < ActiveRecord::Migration[7.0]
  def change
    create_table :contacts do |t|
      t.string :name
      t.string :phone
      t.bigint :building_id

      t.timestamps
    end
  end
end
