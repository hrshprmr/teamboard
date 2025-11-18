FactoryBot.define do
  factory :task do
    title { "MyString" }
    description { "MyString" }
    tenant { nil }
    project { nil }
    assigned_to { 1 }
  end
end
