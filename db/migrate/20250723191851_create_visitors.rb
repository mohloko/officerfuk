class CreateVisitors < ActiveRecord::Migration[7.0]
  def change
    create_table :visitors do |t|
      t.string :nome
      t.string :apartamento
      t.string :telefone1
      t.string :telefone2
      t.string :email
      t.string :rg
      t.string :cpf
      t.string :tipo
      t.date :nascimento
      t.references :building, null: false, foreign_key: true

      t.timestamps
    end

    add_index :visitors, :cpf
    add_index :visitors, :rg
    add_index :visitors, [:building_id, :apartamento]
  end
end
