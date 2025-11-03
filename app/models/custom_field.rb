class CustomField < ApplicationRecord
    FIELD_TYPES = ["number", "freeform", "enum"].freeze

    belongs_to :client
    has_many :building_custom_field_values, dependent: :destroy

    validates :name, :field_type, :label, presence: true
    validates :field_type, inclusion: { in: FIELD_TYPES }
    validates :name, uniqueness: { scope: :client_id }

    validate :enum_field_options_presence

    private

    def enum_field_options_presence
        if field_type == "enum" && (field_options.nil? || field_options.empty?)
            errors.add(:field_options, "must be present for enum field type")
        end
    end
end