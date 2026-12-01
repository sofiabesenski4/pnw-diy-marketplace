# frozen_string_literal: true

require 'solidus_starter_frontend_spec_helper'

RSpec.describe 'Terms and conditions page', type: :request do
  before { create(:store) }

  it 'renders the terms in the storefront layout' do
    get terms_path

    aggregate_failures do
      expect(response).to have_http_status(:ok)
      expect(response).to render_template(layout: 'layouts/storefront')
      page = Nokogiri::HTML(response.body)
      expect(page.at_css('title').text).to include('Terms and Conditions')
      expect(page.at_css('h1').text).to eq('Terms and Conditions')
      expect(page.css('h2[id]').map { |h| h['id'] }).to include('services', 'purchases', 'contact')
    end
  end

  it 'is linked from the footer' do
    get root_path

    footer = Nokogiri::HTML(response.body).at_css('footer')
    expect(footer.at_css("a[href='#{terms_path}']").text).to eq('Terms and Conditions')
  end

  it 'links to the hosted privacy policy from the footer and the terms' do
    get terms_path

    page = Nokogiri::HTML(response.body)
    privacy_url = ApplicationHelper::PRIVACY_POLICY_URL
    aggregate_failures do
      expect(page.at_css("footer a[href='#{privacy_url}']").text).to eq('Privacy Policy')
      expect(page.at_css("#ppno + p a[href='#{privacy_url}']").text).to eq('Privacy Policy')
    end
  end
end
