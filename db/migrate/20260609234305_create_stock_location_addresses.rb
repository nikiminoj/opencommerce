class CreateStockLocationAddresses < ActiveRecord::Migration[8.1]
  def change
    create_table :stock_location_addresses, id: :uuid do |t|
      t.string :address_1, null: false
      t.string :address_2
      t.string :company
      t.string :country_code, null: false
      t.string :phone
      t.string :province
      t.string :postal_code
      t.json :metadata
      t.timestamps
    end
  end
end
