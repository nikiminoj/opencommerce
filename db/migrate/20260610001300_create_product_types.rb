class CreateProductTypes < ActiveRecord::Migration[8.1]
  def change
    create_table :product_types, id: :uuid do |t|
      t.string :value, null: false
      t.string :external_id
      t.jsonb :metadata
      t.datetime :deleted_at
      t.timestamps
    end

    add_index :product_types, [ :value ], unique: true, where: "deleted_at is NULL"
  end
end
