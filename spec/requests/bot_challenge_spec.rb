# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Bot challenge' do
  before do
    allow(BotChallengePage::BotChallengePageController.bot_challenge_config).to receive(:enabled).and_return(true)
  end

  it 'renders the challenge page in the spotlight layout for a top-level catalog search' do
    get '/catalog.rss'

    expect(response).to have_http_status(:forbidden)
    expect(response.body).to include('id="content"')
  end
end
