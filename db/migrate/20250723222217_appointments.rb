class Appointments < ActiveRecord::Migration[7.0]
  def change
    create_table :appointments do |t|
      t.references :building, null: false, foreign_key: true
      t.references :visitor, null: false, foreign_key: true
      t.datetime :data_visita, null: false
      t.text :observacoes
      t.string :status, default: 'ativa'
      t.string :apartamento_visitado
      t.string :autorizador

      t.timestamps
    end

    add_index :appointments, :data_visita
    add_index :appointments, [:building_id, :data_visita]
    add_index :appointments, [:visitor_id, :data_visita]
    add_index :appointments, :status
  end
end
