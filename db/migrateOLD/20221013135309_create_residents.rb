class CreateResidents < ActiveRecord::Migration[7.0]
  def change
    create_table :residents do |t|
      t.string :name
      t.string :rg
      t.string :cpf
      t.string :email
      t.string :mobile
      t.string :workphone
      t.string :homephone
      t.date :birthdate
      t.string :kind
      t.string :apartment

      t.timestamps
    end
  end
end
