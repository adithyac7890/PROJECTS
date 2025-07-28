class SosReport < ApplicationRecord
  validates :latitude, :longitude, :status, presence: true
end
