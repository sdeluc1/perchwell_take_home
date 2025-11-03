FactoryBot.define do
  factory :building_custom_field_value do
    association :building
    association :custom_field

    value { "Default Value" }

    # Convenient traits for matching field types
    trait :number_value do
      association :custom_field, factory: [:custom_field, :number]
      value { "10" }
    end

    trait :enum_value do
      association :custom_field, factory: [:custom_field, :enum]
      value { "Option A" }
    end

    trait :freeform_value do
      association :custom_field, factory: [:custom_field, :freeform]
      value { "Some text" }
    end
  end
end
