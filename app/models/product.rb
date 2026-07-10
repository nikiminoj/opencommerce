class Product < ApplicationRecord
  enum :status, -> { "" }, validate: true
  belongs_to :product_collection

  has_many :variants, class_name: "ProductVariant", dependent: :destroy
  has_many :images, class_name: "ProductImage", dependent: :destroy
  has_many :options, class_name: "ProductOption", dependent: :destroy
end
