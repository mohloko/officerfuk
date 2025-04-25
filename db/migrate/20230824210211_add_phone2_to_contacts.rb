class AddPhone2ToContacts < ActiveRecord::Migration[7.0]
  def change
    add_column :contacts, :phone2, :string
  end
end
