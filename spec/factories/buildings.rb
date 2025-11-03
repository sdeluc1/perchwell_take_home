FactoryBot.define do
  factory :building do
    client
    address { "123 Main St" }
    city { "New York" }
    state { "NY" }
    zip { "10001" }
  end
end
