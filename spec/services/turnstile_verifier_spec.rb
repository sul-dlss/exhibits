# frozen_string_literal: true

require 'rails_helper'

RSpec.describe TurnstileVerifier do
  subject(:verify) { described_class.verify(token:, remote_ip: '1.2.3.4', secret_key: 'secret') }

  let(:token) { 'token' }
  let(:response_body) { { success: true } }
  let!(:request) do
    stub_request(:post, described_class::VERIFY_URL)
      .with(body: { secret: 'secret', response: 'token', remoteip: '1.2.3.4' })
      .to_return(body: response_body.to_json, headers: { 'Content-Type' => 'application/json' })
  end

  context 'when Cloudflare accepts the token' do
    it { is_expected.to be true }
  end

  context 'when Cloudflare rejects the token' do
    let(:response_body) { { success: false, 'error-codes': ['invalid-input-response'] } }

    it { is_expected.to be false }
  end

  context 'when the token is missing' do
    let(:token) { '' }

    it 'does not call Cloudflare' do
      expect(verify).to be false
      expect(request).not_to have_been_requested
    end
  end

  context 'when Cloudflare is unreachable' do
    before { stub_request(:post, described_class::VERIFY_URL).to_timeout }

    it { is_expected.to be false }
  end
end
