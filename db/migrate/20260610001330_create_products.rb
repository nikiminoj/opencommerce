class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products, id: :uuid do |t|
      t.string :title
      t.string :slug
      t.belongs_to :product_collection, foreign_key: true, null: true, type: :uuid, index: false
      t.belongs_to :product_type, foreign_key: true, null: true, type: :uuid, index: false
      t.string :subtitle
      t.text :description
      t.string :status, null: false, default: "draft"
      t.string :thumbnail_url
      t.float :weight
      t.float :length
      t.float :height
      t.float :width
      t.string :origin_country
      t.string :hs_code
      t.string :mid_code
      t.boolean :discountable, null: false, default: true
      t.string :external_id
      t.jsonb :metadata, null: false, default: {}
      t.datetime :deleted_at
      t.timestamps
    end

    add_index :products, [ :slug ], unique: true, where: "deleted_at is NULL"
    add_index :products, [ :product_type_id ], where: "deleted_at is NULL"
    add_index :products, [ :product_collection_id ], where: "deleted_at is NULL"
    add_index :products, [ :status ], where: "deleted_at is NULL"
  end
end
