require 'rails_helper'

RSpec.describe "Tweets", type: :system do
  before do
    driven_by(:rack_test)
  end

  # DBに保存される、遅延評価なしで
  let!(:tweet) { create(:tweet) } 

  # ツイートの一覧画面のテスト
  describe 'List Screen' do
    before do
      visit tweets_path
    end

    describe '#index' do
      it 'ツイートの内容が表示されること' do
        expect(page).to have_content tweet.content
      end

      it '詳細画面へのリンクが表示されていること' do
        expect(page).to have_link "Show this tweet", href: tweet_path(tweet)
      end

      it 'ツイートを新規投稿するためのボタンが表示されていること' do
        expect(page).to have_link "New tweet", href: new_tweet_path
      end
    end
  end
end
