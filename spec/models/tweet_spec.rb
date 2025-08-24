require 'rails_helper'

RSpec.describe Tweet, type: :model do
  let(:tweet) { build(:tweet) } 

  it 'contentがあれば有効であること' do
    expect(tweet).to  be_valid
  end

  it 'contentが空だと無効であること' do
    tweet.content = ''
    expect(tweet).to_not be_valid
  end

  it 'contentが140文字を超えると、無効であること' do
    tweet.content = Faker::Lorem.characters(number: 141)
    expect(tweet).to_not be_valid  
  end
end
