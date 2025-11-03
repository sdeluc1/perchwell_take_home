# app/models/building.rb
# Model representing a building belonging to a client
class Building < ApplicationRecord
    belongs_to :client
    has_many :building_custom_field_values, dependent: :destroy
    has_many :custom_fields, through: :client

    accepts_nested_attributes_for :building_custom_field_values

    validates :address, :city, :state, :zip, presence: true

    # Returns a hash of custom field names to their corresponding values for this building
    # Includes all custom fields defined for the client, with empty string for unset fields
    def custom_field_values_hash
        # Creates a hash mapping custom_field_id to BuildingCustomFieldValue for quick lookup
        values_by_field_id = building_custom_field_values.index_by(&:custom_field_id)

        # Iterates over all custom fields for the client to build the result hash
        # If a value exists for the field, it uses that; otherwise, it uses an empty string
        client.custom_fields.each_with_object({}) do |custom_field, hash|
            field_val = values_by_field_id[custom_field.id]
            hash[custom_field.name] = field_val ? field_val.value : ""
        end
    end
end