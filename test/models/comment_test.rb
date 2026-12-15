require "test_helper"

class CommentTest < ActiveSupport::TestCase
  setup do
        @user = User.create!(
      email: "test#{SecureRandom.hex(4)}@example.com",
      password: "password123",
      password_confirmation: "password123"
    )
  end
  # 1. Валидный (с постом)
  test "is valid with body and post" do
    post = Post.create(title: "Заголовок", body: "Текст",user: @user)
    comment = Comment.new(body: "Комментарий", post: post)
    assert comment.valid?
  end

  # 2. Без body — невалиден
  test "is invalid without body" do
    post = Post.create(title: "Заголовок", body: "Текст",user: @user)
    comment = Comment.new(body: nil, post: post)
    assert_not comment.valid?
    assert_includes comment.errors[:body], "can't be blank"
  end

  # 3. Без post — невалиден (belongs_to обязателен)
  test "is invalid without post" do
    comment = Comment.new(body: "Комментарий")
    assert_not comment.valid?
    assert_includes comment.errors[:post], "must exist"
  end

  # 4. Ассоциация: у поста есть комментарии
  test "post has many comments" do
    post = Post.create(title: "Заголовок", body: "Текст",user: @user)
    post.comments.create(body: "Первый")
    post.comments.create(body: "Второй")
    assert_equal 2, post.comments.count
  end

  # 5. dependent: :destroy — при удалении поста комментарии удаляются
  test "deleting post destroys comments" do
    post = Post.create(title: "Заголовок", body: "Текст",user: @user)
    post.comments.create(body: "Комментарий")

    assert_difference("Comment.count", -1) do
      post.destroy
    end
  end
end