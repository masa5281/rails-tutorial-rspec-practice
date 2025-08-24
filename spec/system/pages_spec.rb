require 'rails_helper'

RSpec.describe "Pages", type: :system do
  before do
    driven_by(:rack_test)
  end

  describe '#home' do
    it 'トップページが表示されること' do
      visit root_path
      expect(page.status_code).to eq(200)
    end
  end
end
