class AddUserReferenceToCars < ActiveRecord::Migration[7.0]
  def change
    add_reference :cars, :resident, null: false, foreign_key: true
  end
end
