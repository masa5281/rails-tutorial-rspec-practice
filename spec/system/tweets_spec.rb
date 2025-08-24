require 'rails_helper'

RSpec.describe "Tweets", type: :system do
  before do
    driven_by(:rack_test)
  end

  # DBに保存される、遅延評価なしで
  let!(:tweet) { create(:tweet) } 

  # ツイートの一覧画面のテスト
  describe 'List screen' do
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

  # ツイート投稿画面のテスト
  describe 'Post screen' do
    before do
      visit new_tweet_path
    end

    describe '#new' do
      it 'ツイート投稿フォームが表示されていること' do
        expect(page).to have_field 'tweet[content]'
      end

      it 'ツイート作成ボタンが表示されていること' do
        expect(page).to have_button 'Create Tweet'
      end

      it 'ツイート一覧画面へのリンクが表示されていること' do
        expect(page).to have_link 'Back to tweets', href: tweets_path
      end
    end

    describe '#create' do
      it '適切なツイートを作成後、詳細画面にリダイレクトすること' do
        fill_in 'tweet[content]', with: Faker::Lorem.characters(number: 100)
        click_button "Create Tweet"
        expect(current_path).to eq tweet_path(Tweet.last)
      end

      it '遷移先のページで、ツイート内容が表示されていること' do
        fill_in 'tweet[content]', with: Faker::Lorem.characters(number: 100)
        click_button "Create Tweet"
        expect(page).to  have_content Tweet.last.content
      end

      it "エラーメッセージの「Content can't be blank」が表示されていること" do
        click_button "Create Tweet"
        expect(page).to have_content "Content can't be blank"
      end

      it '投稿が空の場合に、ステータスコードの422がレスポンスされること' do
        click_button "Create Tweet"
        expect(page).to have_http_status(422)
      end

      it 'エラーメッセージの「Content is too long (maximum is 140 characters)」が表示されること' do
        fill_in 'tweet[content]', with: Faker::Lorem.characters(number: 141)
        click_button "Create Tweet"
        expect(page).to have_content "Content is too long (maximum is 140 characters)"
      end

      it '文字数が多い場合に、ステータスコードの422がレスポンスされること' do
        fill_in 'tweet[content]', with: Faker::Lorem.characters(number: 141)
        click_button "Create Tweet"
        expect(page).to have_http_status(422)
      end
    end
  end

  describe 'Details screen' do
    before do
      visit tweet_path(tweet)
    end
    describe '#show' do
      it 'ツイートの内容が表示されていること' do
        expect(page).to have_content tweet.content
      end

      it '詳細画面へのリンクが表示されること' do
        expect(page).to have_link "Edit this tweet", href: edit_tweet_path(tweet)
      end

      it '投稿一覧画面へのリンクが表示されること' do
        expect(page).to have_link "Back to tweets", href: tweets_path
      end
    end

    describe '#destroy' do
      it 'ツイート数が1件減少すること' do
        count = Tweet.count
        click_on "Destroy this tweet"
        expect(Tweet.count).to eq (count - 1)
      end

      it '投稿削除後に投稿一覧画面が表示されること' do
        click_on "Destroy this tweet"
        expect(current_path).to eq tweets_path
      end
    end
  end

  describe 'Editing screen' do
    before do
      visit edit_tweet_path(tweet)
    end
    describe '#edit' do
      it 'ツイート内容を編集するフォームが表示されること' do
        expect(page).to have_field 'tweet[content]', with: tweet.content
      end

      it '更新ボタンが表示されること' do
        expect(page).to have_button 'Update Tweet'
      end

      it '投稿内容の詳細画面へのリンクが表示されること' do
        expect(page).to have_link 'Show this tweet', href: tweet_path(tweet)
      end

      it '投稿一覧画面へのリンクが表示されること' do
        expect(page).to have_link 'Back to tweets', href: tweets_path
      end
    end

    describe '#update' do
      it '投稿を更新後に、詳細画面にリダイレクトすること' do
        fill_in 'tweet[content]', with: Faker::Lorem.characters(number: 100)
        click_button 'Update Tweet'
        expect(current_path).to eq tweet_path(Tweet.last)
      end

      it '遷移先のページで、投稿内容が表示されること' do
        fill_in 'tweet[content]', with: Faker::Lorem.characters(number: 100)
        click_button 'Update Tweet'
        expect(page).to have_content Tweet.last.content
      end

      it "エラーメッセージの「Content can't be blank」が表示されていること" do
        fill_in 'tweet[content]', with: ""
        click_button 'Update Tweet'
        expect(page).to have_content "Content can't be blank"
      end

      it '投稿が空の場合に、ステータスコードの422がレスポンスされること' do
        fill_in 'tweet[content]', with: ""
        click_button 'Update Tweet'
        expect(page).to have_http_status(422)
      end

      it 'エラーメッセージの「Content is too long (maximum is 140 characters)」が表示されること' do
        fill_in 'tweet[content]', with: Faker::Lorem.characters(number: 141)
        click_button "Update Tweet"
        expect(page).to have_content "Content is too long (maximum is 140 characters)"
      end

      it '文字数が多い場合に、ステータスコードの422がレスポンスされること' do
        fill_in 'tweet[content]', with: Faker::Lorem.characters(number: 141)
        click_button "Update Tweet"
        expect(page).to have_http_status(422)
      end
    end
  end
end
