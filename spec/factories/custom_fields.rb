FactoryBot.define do
  factory :custom_field do
    association :client
    sequence(:name) { |n| "custom_field_#{n}" }
    sequence(:label) { |n| "Custom Field #{n}" }

    trait :number do
      field_type { "number" }
      field_options { [] }
    end

    trait :enum do
      field_type { "enum" }
      field_options { ["Option A", "Option B", "Option C"] }
    end

    trait :freeform do
      field_type { "freeform" }
      field_options { [] }
    end

    # Common presets for convenience
    factory :number_field, traits: [:number]
    factory :enum_field, traits: [:enum]
    factory :freeform_field, traits: [:freeform]
  end
end
