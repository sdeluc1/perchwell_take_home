require "rails_helper"

RSpec.describe Client, type: :model do
  describe "associations" do
    it { should have_many(:custom_fields).dependent(:destroy) }
    it { should have_many(:buildings).dependent(:destroy) }
  end

  describe "validations" do
    it { should validate_presence_of(:name) }
  end

  describe "factory" do
    it "creates a valid client" do
      client = build(:client)
      expect(client).to be_valid
    end
  end
end
