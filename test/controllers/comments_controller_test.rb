require "test_helper"

class CommentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(email: "author@example.com", password: "password123", password_confirmation: "password123")
    @other_user = User.create!(email: "other@example.com", password: "password123", password_confirmation: "password123")
    @post = @user.posts.create!(title: "Заголовок", body: "Текст поста")
  end

  # 1. Создать комментарий (залогинен)
  test "should create comment when signed in" do
    sign_in @user

    assert_difference("Comment.count", 1) do
      post post_comments_url(@post), params: { comment: { body: "Комментарий" } }
    end

    assert_redirected_to post_url(@post)
    assert_equal "Комментарий", Comment.last.body
  end

  # 2. Пустой комментарий — не создаётся, редирект с alert
  test "should not create empty comment" do
    sign_in @user

    assert_no_difference("Comment.count") do
      post post_comments_url(@post), params: { comment: { body: "" } }
    end

    assert_redirected_to post_url(@post)
  end

  # 3. Гость не может комментировать
  test "guest cannot create comment" do
    assert_no_difference("Comment.count") do
      post post_comments_url(@post), params: { comment: { body: "Комментарий" } }
    end

    assert_redirected_to new_user_session_url
  end

  # 4. Автор поста удаляет комментарий
  test "post author can destroy comment" do
    sign_in @user
    comment = @post.comments.create!(body: "Комментарий")

    assert_difference("Comment.count", -1) do
      delete post_comment_url(@post, comment)
    end

    assert_redirected_to post_url(@post)
  end

  # 5. Другой пользователь НЕ может удалить чужой комментарий (IDOR)
  test "other user cannot destroy comment" do
    sign_in @other_user
    comment = @post.comments.create!(body: "Комментарий")

    assert_no_difference("Comment.count") do
      delete post_comment_url(@post, comment)
    end

    assert_response :not_found
  end

  # 6. Несуществующий комментарий — 404
  test "destroy non-existent comment returns 404" do
    sign_in @user

    delete post_comment_url(@post, 999)

    assert_response :not_found
  end
end