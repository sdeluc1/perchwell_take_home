class BuildingCustomFieldValue < ApplicationRecord
    belongs_to :building
    belongs_to :custom_field

    validates :value, presence: true
    validate :valid_field_type_value

    private

    def valid_field_type_value
        case custom_field.field_type
        when "number"
            errors.add(:value, "must be a number") unless is_number?(value)
        when "enum"
            allowed_values = custom_field.field_options || []
            errors.add(:value, "is not included in the list") unless allowed_values.include?(value)
        end
    end

    def is_number?(str)
        true if Float(str) rescue false
    end
end