# Delete all records to avoid duplication when seeding
Client.destroy_all

# Create sample clients
client1 = Client.create!(name: "Summit Properties LLC")
client2 = Client.create!(name: "Harborview Developments")
client3 = Client.create!(name: "Ironwood Construction")
client4 = Client.create!(name: "Blue Horizon Realty")
client5 = Client.create!(name: "Golden Gate Building Co.")

# Create sample buildings for each client
building1 = Building.create!(client: client1, address: "123 Summit St", city: "Denver", state: "CO", zip: "80202")
building2 = Building.create!(client: client2, address: "456 Harbor Ave", city: "San Francisco", state: "CA", zip: "94111")
building3 = Building.create!(client: client3, address: "789 Ironwood Rd", city: "Austin", state: "TX", zip: "73301")
building4 = Building.create!(client: client4, address: "101 Blue Horizon Blvd", city: "Miami", state: "FL", zip: "33101")
building5 = Building.create!(client: client5, address: "202 Golden Gate Dr", city: "Los Angeles", state: "CA", zip: "90001")

# Create sample custom fields
custom_field1 = CustomField.create!(client: client1, name: "number_of_floors", label: "Number of Floors", field_type: "number")
custom_field2 = CustomField.create!(client: client1, name: "building_type", label: "Building Type", field_type: "enum", field_options: ["Residential", "Commercial", "Industrial"])
custom_field3 = CustomField.create!(client: client2, name: "living_room_color", label: "Living Room Color", field_type: "freeform")
custom_field4 = CustomField.create!(client: client2, name: "number_of_bedrooms", label: "Number of Bedrooms", field_type: "number")
custom_field5 = CustomField.create!(client: client3, name: "roof_type", label: "Roof Type", field_type: "enum", field_options: ["Flat", "Gabled", "Hipped"])
custom_field6 = CustomField.create!(client: client3, name: "garage_size", label: "Garage Size", field_type: "number")
custom_field7 = CustomField.create!(client: client4, name: "exterior_color", label: "Exterior Color", field_type: "freeform")
custom_field8 = CustomField.create!(client: client4, name: "type_of_walkway", label: "Type of Walkway", field_type: "enum", field_options: ["Brick", "Concrete", "None"])
custom_field9 = CustomField.create!(client: client5, name: "number_of_units", label: "Number of Units", field_type: "number")
custom_field10 = CustomField.create!(client: client5, name: "heating_type", label: "Heating Type", field_type: "enum", field_options: ["Central", "Electric", "None"])
custom_field11 = CustomField.create!(client: client1, name: "parking_spaces", label: "Parking Spaces", field_type: "number")

# Create sample building custom field values
BuildingCustomFieldValue.create!(building: building1, custom_field: custom_field1, value: "5")
BuildingCustomFieldValue.create!(building: building1, custom_field: custom_field2, value: "Commercial")
BuildingCustomFieldValue.create!(building: building2, custom_field: custom_field3, value: "Sky Blue")
BuildingCustomFieldValue.create!(building: building2, custom_field: custom_field4, value: "3")
BuildingCustomFieldValue.create!(building: building3, custom_field: custom_field5, value: "Gabled")
BuildingCustomFieldValue.create!(building: building3, custom_field: custom_field6, value: "2")
BuildingCustomFieldValue.create!(building: building4, custom_field: custom_field7, value: "Sunny Yellow")
BuildingCustomFieldValue.create!(building: building4, custom_field: custom_field8, value: "Brick")
BuildingCustomFieldValue.create!(building: building5, custom_field: custom_field9, value: "10")
BuildingCustomFieldValue.create!(building: building5, custom_field: custom_field10, value: "Central")


puts "Seeding completed successfully!"
