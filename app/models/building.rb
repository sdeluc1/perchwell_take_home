class Building < ApplicationRecord
    belongs_to :client
    has_many :building_custom_field_values, dependent: :destroy

    validates :address, :city, :state, :zip, presence: true
end