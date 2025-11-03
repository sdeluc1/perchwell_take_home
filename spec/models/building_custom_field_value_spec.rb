require 'rails_helper'

RSpec.describe BuildingCustomFieldValue, type: :model do
  let(:client) { create(:client) }
  let(:building) { create(:building, client: client) }

  context "validations" do
    describe "presence of value" do
      let(:custom_field) { create(:custom_field, client: client, field_type: "number") }
      subject { described_class.new(building: building, custom_field: custom_field, value: 1) }

      it { should validate_presence_of(:value) }
    end

    describe "field type validations" do
      it "accepts numeric values for number fields" do
        number_field = create(:custom_field, client: client, field_type: "number")
        bcfv = build(:building_custom_field_value, building: building, custom_field: number_field, value: 10)
        expect(bcfv).to be_valid
      end

      it "rejects non-numeric values for number fields" do
        number_field = create(:custom_field, client: client, field_type: "number")
        bcfv = build(:building_custom_field_value, building: building, custom_field: number_field, value: "foo")
        expect(bcfv).not_to be_valid
      end

      it "accepts only defined options for enum fields" do
        enum_field = create(:custom_field, client: client, field_type: "enum", field_options: ["Residential", "Commercial"])
        bcfv = build(:building_custom_field_value, building: building, custom_field: enum_field, value: "Residential")
        expect(bcfv).to be_valid
      end

      it "rejects invalid options for enum fields" do
        enum_field = create(:custom_field, client: client, field_type: "enum", field_options: ["Residential", "Commercial"])
        bcfv = build(:building_custom_field_value, building: building, custom_field: enum_field, value: "Industrial")
        expect(bcfv).not_to be_valid
      end

      it "accepts any value for freeform fields" do
        freeform_field = create(:custom_field, client: client, field_type: "freeform")
        bcfv = build(:building_custom_field_value, building: building, custom_field: freeform_field, value: "Blue")
        expect(bcfv).to be_valid
      end
    end
  end
end
