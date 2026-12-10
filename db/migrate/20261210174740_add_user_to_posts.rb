class AddUserToPosts < ActiveRecord::Migration[8.0]
  def up
    add_reference :posts, :user, foreign_key: true   # без null: false

    # Создаём дефолтного пользователя (если нет)
    default_user = User.find_or_create_by!(email: "admin@example.com") do |u|
      u.password = "password123"
      u.password_confirmation = "password123"
    end

    # Привязываем старые посты к дефолтному пользователю
    Post.where(user_id: nil).update_all(user_id: default_user.id)

    # Теперь можно сделать NOT NULL
    change_column_null :posts, :user_id, false
  end

  def down
    change_column_null :posts, :user_id, true
    remove_reference :posts, :user, foreign_key: true
  end
end