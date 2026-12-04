# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'oEmbed embed' do
  let(:url) { 'https://purl.stanford.edu/cw048rg4268' }

  context 'when the provider returns an embeddable resource' do
    before do
      allow(OEmbed::Providers).to receive(:get)
        .and_return(OEmbed::Response.create_for({ 'type' => 'rich', 'html' => '<iframe></iframe>' }.to_json, nil, url,
                                                'json'))
    end

    it 'renders the embed html' do
      get '/oembed/embed', params: { url:, maxheight: '600' }

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to eq('html' => '<iframe></iframe>')
    end
  end

  context 'when the provider says the resource is not embeddable' do
    before do
      allow(OEmbed::Providers).to receive(:get).and_raise(OEmbed::UnknownResponse, 400)
    end

    it 'responds with a 400 and empty html' do
      get '/oembed/embed', params: { url:, maxheight: '600' }

      expect(response).to have_http_status(:bad_request)
      expect(response.parsed_body).to eq('html' => '')
    end
  end
end
