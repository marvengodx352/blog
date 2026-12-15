require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create!(
      email: "test#{SecureRandom.hex(4)}@example.com",
      password: "password123",
      password_confirmation: "password123"
    )
  end

    test "search filters posts by title" do
    Post.create!(title: "Про Ruby", body: "Текст", user: @user)
    Post.create!(title: "Про Rails", body: "Текст", user: @user)

    get posts_url, params: { q: "Ruby" }

    assert_response :success
    assert_match "Про Ruby", response.body
    assert_no_match "Про Rails", response.body
  end

  test "search is case-insensitive" do
    Post.create!(title: "Про Ruby", body: "Текст", user: @user)

    get posts_url, params: { q: "ruby" }

    assert_response :success
    assert_match "Про Ruby", response.body
  end

  test "search with empty query returns all posts" do
    Post.create!(title: "Про Ruby", body: "Текст", user: @user)
    Post.create!(title: "Про Rails", body: "Текст", user: @user)

    get posts_url, params: { q: "" }

    assert_response :success
    assert_match "Про Ruby", response.body
    assert_match "Про Rails", response.body
  end

  test "search with no matches returns empty" do
    Post.create!(title: "Про Ruby", body: "Текст", user: @user)

    get posts_url, params: { q: "Python" }

    assert_response :success
    assert_no_match "Про Ruby", response.body
  end
end