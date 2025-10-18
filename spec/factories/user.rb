FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "steven.spielberg#{n}@email.com" }
    password { '123456' }
  end
end
