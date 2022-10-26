class CreateResidents < ActiveRecord::Migration[7.0]
  def change
    create_table :residents do |t|
      t.string :name
      t.string :rg
      t.string :cpf
      t.string :workphone
      t.string :homephone

      t.timestamps
    end
  end
end
