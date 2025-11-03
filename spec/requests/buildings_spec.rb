require 'rails_helper'

RSpec.describe "Buildings API", type: :request do
  let(:client) { create(:client) }
  let!(:building) { create(:building, client: client, address: "123 Main St") }

  let!(:number_field) { create(:custom_field, client: client, field_type: "number", name: "number_of_floors") }
  let!(:enum_field) { create(:custom_field, client: client, field_type: "enum", name: "building_type", field_options: ["Residential", "Commercial"]) }
  let!(:freeform_field) { create(:custom_field, client: client, field_type: "freeform", name: "notes") }

  let!(:bcfv_number) { create(:building_custom_field_value, building: building, custom_field: number_field, value: 5) }
  let!(:bcfv_enum) { create(:building_custom_field_value, building: building, custom_field: enum_field, value: "Residential") }
  let!(:bcfv_freeform) { create(:building_custom_field_value, building: building, custom_field: freeform_field, value: "Some notes") }

  describe "GET /api/v1/buildings" do
    it "returns a paginated list of buildings with custom fields" do
      get "/api/v1/buildings", params: { page: 1, per_page: 10 }

      expect(response).to have_http_status(:success)
      json = JSON.parse(response.body)
      expect(json["status"]).to eq("success")
      expect(json["buildings"].first["address"]).to eq(building.address)
      expect(json["buildings"].first["number_of_floors"]).to eq("5")
      expect(json["buildings"].first["building_type"]).to eq("Residential")
      expect(json["buildings"].first["notes"]).to eq("Some notes")
    end
  end

  describe "POST /api/v1/buildings" do
    it "creates a building with valid custom fields" do
      post "/api/v1/buildings", params: {
        building: {
          address: "456 New St",
          city: "New City",
          state: "NY",
          zip: "10001",
          client_id: client.id,
          building_custom_field_values_attributes: [
            { custom_field_id: number_field.id, value: 10 },
            { custom_field_id: enum_field.id, value: "Commercial" },
            { custom_field_id: freeform_field.id, value: "New notes" }
          ]
        }
      }

      expect(response).to have_http_status(:created)
      json = JSON.parse(response.body)
      expect(json["status"]).to eq("success")
      expect(json["building"]["address"]).to eq("456 New St")
      expect(json["building"]["number_of_floors"]).to eq("10")
      expect(json["building"]["building_type"]).to eq("Commercial")
      expect(json["building"]["notes"]).to eq("New notes")
    end

    it "returns errors for invalid custom field values" do
      post "/api/v1/buildings", params: {
        building: {
          address: "789 Invalid St",
          city: "New City",
          state: "NY",
          zip: "10001",
          client_id: client.id,
          building_custom_field_values_attributes: [
            { custom_field_id: enum_field.id, value: "InvalidOption" }
          ]
        }
      }

      expect(response).to have_http_status(:unprocessable_entity)
      json = JSON.parse(response.body)
      expect(json["status"]).to eq("error")
      expect(json["message"]).to include("value is not included in the list")
    end
  end

  describe "PATCH /api/v1/buildings/:id" do
    it "updates building attributes and custom fields" do
      patch "/api/v1/buildings/#{building.id}", params: {
        building: {
          address: "123 Updated St",
          building_custom_field_values_attributes: [
            { id: bcfv_enum.id, value: "Commercial" },
            { id: bcfv_number.id, value: 12 }
          ]
        }
      }

      expect(response).to have_http_status(:success)
      building.reload
      expect(building.address).to eq("123 Updated St")
      expect(bcfv_enum.reload.value).to eq("Commercial")
      expect(bcfv_number.reload.value).to eq("12")
    end
  end
end
