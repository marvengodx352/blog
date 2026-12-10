class CommentsController < ApplicationController
    before_action :authenticate_user!
  before_action :set_post

  def create
    @comment = @post.comments.build(comment_params)
    if @comment.save
      redirect_to @post, notice: "Комментарий добавлен"
    else
      redirect_to @post, alert: "Комментарий не может быть пустым"
    end
  end

  def destroy
    @comment = @post.comments.find(params[:id])
  raise ActiveRecord::RecordNotFound unless @post.user == current_user
    @comment.destroy
    redirect_to @post, notice: "Комментарий удалён"
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end

  def comment_params
    params.require(:comment).permit(:body)
  end
end