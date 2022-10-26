class AddEmailToResidents < ActiveRecord::Migration[7.0]
  def change
    add_column :residents, :email, :string
  end
end
