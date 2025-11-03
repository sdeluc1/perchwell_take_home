require "rails_helper"

RSpec.describe Building, type: :model do
  describe "associations" do
    it { should belong_to(:client) }
    it { should have_many(:building_custom_field_values).dependent(:destroy) }
    it { should have_many(:custom_fields).through(:client) }
  end

  describe "validations" do
    it { should validate_presence_of(:address) }
    it { should validate_presence_of(:city) }
    it { should validate_presence_of(:state) }
    it { should validate_presence_of(:zip) }
  end

  describe "#custom_field_values_hash" do
    let(:client) { create(:client) }
    let!(:number_field) { create(:custom_field, :number, client: client, name: "number_of_floors") }
    let!(:enum_field) { create(:custom_field, :enum, client: client, name: "building_type") }
    let!(:building) { create(:building, client: client) }

    before do
      create(:building_custom_field_value, building: building, custom_field: number_field, value: "10")
    end

    it "returns a hash mapping custom field names to values" do
      result = building.custom_field_values_hash
      expect(result).to include("number_of_floors" => "10")
      expect(result).to include("building_type" => "")
    end
  end

  describe "factory" do
    it "creates a valid building" do
      building = build(:building)
      expect(building).to be_valid
    end
  end
end
