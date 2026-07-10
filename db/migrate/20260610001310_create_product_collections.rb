class CreateProductCollections < ActiveRecord::Migration[8.1]
  def change
    create_table :product_collections, id: :uuid do |t|
      t.string :title
      t.string :slug
      t.string :external_id
      t.jsonb :metadata, null: false, default: {}
      t.datetime :deleted_at
      t.timestamps
    end

    add_index :product_collections, [ :slug ], unique: true, where: "deleted_at is NULL"
  end
end
