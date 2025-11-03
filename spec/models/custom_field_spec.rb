require "rails_helper"

RSpec.describe CustomField, type: :model do
  describe "associations" do
    it { should belong_to(:client) }
    it { should have_many(:building_custom_field_values).dependent(:destroy) }
  end

  describe "validations" do
    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:label) }
    it { should validate_presence_of(:field_type) }

    it "is valid for number, enum, and freeform field types" do
      expect(build(:custom_field, :number)).to be_valid
      expect(build(:custom_field, :enum)).to be_valid
      expect(build(:custom_field, :freeform)).to be_valid
    end

    it "is invalid for an unsupported field_type" do
      field = build(:custom_field, field_type: "boolean")
      expect(field).not_to be_valid
    end

    context "when field_type is enum" do
      it "requires field_options to be present" do
        field = build(:custom_field, field_type: "enum", field_options: [])
        expect(field).not_to be_valid
      end
    end
  end
end
