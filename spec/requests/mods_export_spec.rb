# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'MODS export' do
  let(:exhibit) { create(:exhibit) }

  it 'redirects to the PURL MODS endpoint from an exhibit' do
    get "/#{exhibit.slug}/catalog/gk885tn1705.mods"

    expect(response).to redirect_to 'https://purl.stanford.edu/gk885tn1705.mods'
  end

  it 'redirects to the PURL MODS endpoint from the catalog' do
    get '/catalog/gk885tn1705.mods'

    expect(response).to redirect_to 'https://purl.stanford.edu/gk885tn1705.mods'
  end
end
