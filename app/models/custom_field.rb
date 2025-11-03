# app/models/custom_field.rb
# Model representing a custom field defined by a client
class CustomField < ApplicationRecord
    # Allowed field types for custom fields
    FIELD_TYPES = ["number", "freeform", "enum"].freeze

    belongs_to :client
    has_many :building_custom_field_values, dependent: :destroy

    validates :name, :field_type, :label, presence: true
    validates :field_type, inclusion: { in: FIELD_TYPES }
    validates :name, uniqueness: { scope: :client_id }

    validate :enum_field_options_presence

    private

    # Custom validation to ensure field_options is present for enum field type
    def enum_field_options_presence
        if field_type == "enum" && (field_options.nil? || field_options.empty?)
            errors.add(:field_options, "must be present for enum field type")
        end
    end
end