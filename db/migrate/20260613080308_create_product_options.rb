class CreateProductOptions < ActiveRecord::Migration[8.1]
  def change
    create_table :product_options, id: :uuid do |t|
      t.string :title
      t.belongs_to :product, foreign_key: true, null: false, type: :uuid
      t.jsonb :metadata, null: false, default: {}
      t.datetime :deleted_at
      t.timestamps
    end

    add_index :product_options, [ :title, :product_id ], unique: true
  end
end
