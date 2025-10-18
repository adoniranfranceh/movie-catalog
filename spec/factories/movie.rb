FactoryBot.define do
  factory :movie do
    title { 'Titanic' }
    synopsis { 'Jack ficou de fora' }
    release_year { 1997 }
    duration { 194 }
    director { 'James Cameron' }
  end
end
