class CreateStockLocations < ActiveRecord::Migration[8.1]
  def change
    create_table :stock_locations, id: :uuid do |t|
      t.string :name
      t.belongs_to :stock_location_address, type: :uuid
      t.json :metadata
      t.timestamps
    end
  end
end
