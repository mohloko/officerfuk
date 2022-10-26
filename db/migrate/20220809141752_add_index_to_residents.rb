class AddIndexToResidents < ActiveRecord::Migration[7.0]
  def change
    add_index :residents, :id
  end
end
