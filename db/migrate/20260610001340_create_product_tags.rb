class CreateProductTags < ActiveRecord::Migration[8.1]
  def change
    create_table :product_tags, id: :uuid do |t|
      t.string :value, null: false
      t.string :external_id
      t.jsonb :metadata, default: {}, null: false
      t.datetime :deleted_at
      t.timestamps
    end

    add_index :product_tags, [ :value ], unique: true, where: "deleted_at is NULL"
  end
end
