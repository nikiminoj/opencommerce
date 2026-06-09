class StockLocationAddress < ApplicationRecord
  has_many :stock_locations, dependent: :destroy
end
