class CretateArparmentsCondominiumsTable < ActiveRecord::Migration[7.0]
 def change
    create_table :apartments_condominiums, id: false do |t|
      t.belongs_to :apartment
      t.belongs_to :condominium
    end
  end
end
