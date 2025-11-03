# app/models/building_custom_field_value.rb
# Model representing the value of a custom field for a building
class BuildingCustomFieldValue < ApplicationRecord
    belongs_to :building
    belongs_to :custom_field

    validates :value, presence: true
    validate :valid_field_type_value

    private

    # Custom validation to ensure the value matches the custom field's type
    # For example, if the field type is "number", the value should be numeric
    # If the field type is "enum", the value should be one of the allowed options
    def valid_field_type_value
        case custom_field.field_type
        when "number"
            errors.add(:value, "must be a number") unless is_number?(value)
        when "enum"
            allowed_values = custom_field.field_options || []
            errors.add(:value, "is not included in the list") unless allowed_values.include?(value)
        end
    end

    # Helper method to check if a string can be converted to a number
    def is_number?(str)
        true if Float(str) rescue false
    end
end