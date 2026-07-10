class CreateProductVariants < ActiveRecord::Migration[8.1]
  def change
    create_table :product_variants, id: :uuid do |t|
      t.belongs_to :product, foreign_key: true, null: false, type: :uuid
      t.string :title
      t.string :sku
      t.string :barcode
      t.string :ean
      t.string :upc
      t.string :allow_backorder, null: false, default: false
      t.string :manage_inventory, null: false, default: true
      t.string :hs_code
      t.string :origin_country
      t.string :mid_code
      t.string :material
      t.float :weight
      t.float :length
      t.float :height
      t.float :width
      t.jsonb :metadata, null: false, default: {}
      t.integer :variant_rank, default: 0
      t.timestamps
    end
  end
end
