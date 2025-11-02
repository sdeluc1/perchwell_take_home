class CustomField < ApplicationRecord
    FIELD_TYPES = ["number", "freeform", "enum"].freeze

    belongs_to :client, dependent: :destroy
    has_many :building_custom_field_values, dependent: :destroy

    validates :name, :field_type, :label, presence: true
    validates :field_type, inclusion: { in: FIELD_TYPES }
    validates :name, uniqueness: { scope: :client_id }
end