class AddUserToComments < ActiveRecord::Migration[8.0]
  def up
    add_reference :comments, :user, foreign_key: true

    default_user = User.find_or_create_by!(email: "admin@example.com") do |u|
      u.password = "password123"
      u.password_confirmation = "password123"
    end

    Comment.where(user_id: nil).update_all(user_id: default_user.id)

    change_column_null :comments, :user_id, false
  end

  def down
    change_column_null :comments, :user_id, true
    remove_reference :comments, :user, foreign_key: true
  end
end