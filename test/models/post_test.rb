require "test_helper"

class PostTest < ActiveSupport::TestCase
  # 1. Валидный пост
  test "is valid with title and body" do
    post = Post.new(title: "Заголовок", body: "Текст")
    assert post.valid?
  end

  # 2. Без title — невалиден
  test "is invalid without title" do
    post = Post.new(title: nil, body: "Текст")
    assert_not post.valid?
    assert_includes post.errors[:title], "can't be blank"
  end

  # 3. Без body — невалиден
  test "is invalid without body" do
    post = Post.new(title: "Заголовок", body: nil)
    assert_not post.valid?
    assert_includes post.errors[:body], "can't be blank"
  end

  # 4. Короткий title — невалиден
  test "is invalid with short title" do
    post = Post.new(title: "ab", body: "Текст")
    assert_not post.valid?
    assert_includes post.errors[:title], "is too short"
  end
end