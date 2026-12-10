class Post < ApplicationRecord
    validates :title, presence: true, length: {minimum:3}
    validates :body, presence: true
    has_many :comments, dependent: :destroy
    belongs_to :user
end
