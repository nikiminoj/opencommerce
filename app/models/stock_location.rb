class StockLocation < ApplicationRecord
  belongs_to :address, class_name: "StockLocationAddress"
end
