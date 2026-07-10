class CreateProductOptionValues < ActiveRecord::Migration[8.1]
  def change
    create_table :product_option_values, id: :uuid do |t|
      t.string :value
      t.jsonb :metadata, null: true, default: {}
      t.belongs_to :product_option, foreign_key: true, null: false, type: :uuid
      t.timestamps
    end

    add_index :product_option_values, [ :value, :product_option_id ], uique: true, where: "deleted_at IS NULL"
  end
end
