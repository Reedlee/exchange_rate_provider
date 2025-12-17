class Provider < ApplicationRecord
  validates :name, :code, presence: true, uniqueness: true
  validates :api_url, :time_zone, presence: true
end
