class PostsController < ApplicationController
  before_action :authenticate_user!,except: [:index,:show]
  before_action :set_post,only:[:show]
  before_action :set_own_post,only:[:edit,:update,:destroy]
  

  def index
    @posts = Post.all.order(created_at: :desc)
  end

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_to @post,notice: "Post created"
    else
      render :new,status: :unprocessable_entity
    end
  end

  def show

  end

  def new
    @post = current_user.posts.build
  end

  def update
    if @post.update(post_params)
      redirect_to @post,notice: "Post updated"
    else
      render :edit,status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path,notice: "Post deleted"
  end


  private 
  def set_post
    @post = Post.find(params[:id])
  end
  def set_own_post
    @post = current_user.posts.find(params[:id])
  end
  def post_params
    params.require(:post).permit(:title,:body)
  end
end
