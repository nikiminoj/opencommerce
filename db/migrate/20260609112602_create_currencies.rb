class CreateCurrencies < ActiveRecord::Migration[8.1]
  def change
    create_table :currencies, id: :uuid do |t|
      t.string :code, null: false
      t.string :symbol
      t.string :symbol_native
      t.string :name
      t.integer :decimal_digits
      t.integer :rounding
      t.timestamps
    end

    add_index :currencies, [ :code ], unique: true
  end
end
