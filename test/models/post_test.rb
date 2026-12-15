require "test_helper"

class PostTest < ActiveSupport::TestCase
  setup do
        @user = User.create!(
      email: "test#{SecureRandom.hex(4)}@example.com",
      password: "password123",
      password_confirmation: "password123"
    ) 
  end
  # 1. Валидный пост
  test "is valid with title and body" do
    post = Post.new(title: "Заголовок", body: "Текст",user: @user)
    assert post.valid?
  end

  # 2. Без title — невалиден
  test "is invalid without title" do
    post = Post.new(title: nil, body: "Текст",user: @user)
    assert_not post.valid?
    assert_includes post.errors[:title], "can't be blank"
  end

  # 3. Без body — невалиден
  test "is invalid without body" do
    post = Post.new(title: "Заголовок", body: nil,user: @user)
    assert_not post.valid?
    assert_includes post.errors[:body], "can't be blank"
  end

  # 4. Короткий title — невалиден
  test "is invalid with short title" do
    post = Post.new(title: "ab", body: "Текст",user: @user)
    assert_not post.valid?
    assert post.errors[:title].any? { |msg| msg.include?("is too short") }
  end
end