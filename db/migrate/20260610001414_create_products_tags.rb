class CreateProductsTags < ActiveRecord::Migration[8.1]
  def change
    create_table :products_tags, id: :uuid do |t|
      t.belongs_to :product, foreign_key: { to_table: :products }, null: false, type: :uuid
      t.belongs_to :product_tag, foreign_key: { to_table: :product_tags }, null: false, type: :uuid
      t.timestamps
    end
  end
end
