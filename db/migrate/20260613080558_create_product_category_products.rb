class CreateProductCategoryProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :product_category_products, id: :uuid do |t|
      t.belongs_to :product, foreign_key: { to_table: :products }, null: false, type: :uuid
      t.belongs_to :category, foreign_key: { to_table: :product_categories }, null: false, type: :uuid
      t.timestamps
    end
  end
end
