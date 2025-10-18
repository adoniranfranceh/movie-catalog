require 'rails_helper'

RSpec.describe 'Usuário vê catálogo de filmes' do
  context 'a partir da tela inicial' do
    it 'e não está logado' do
      user = create(:user)
      create(:movie, title: 'Titanic', synopsis: 'Jack ficou de fora', user:)

      visit root_path

      expect(page).to have_content('Titanic')
      expect(page).to have_content('Jack ficou de fora')
    end

    it 'e não há filmes' do
      visit root_path

      expect(page).to have_content('Nenhum filme cadastrado.')
    end
  end
end
