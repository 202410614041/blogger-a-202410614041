class PostsController < ApplicationController
  before_action :set_post, only: %i[show edit update destroy]
  # Tüm postları listelediğin yer (Geri gidince buraya gelir)
  def index
    @posts = Post.all
  end

  # Sadece tek bir postu gösterdiğin yer
  def show
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.new(post_params)
    if @post.save
      redirect_to @post
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to @post
    else
      render :edit
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "Post silindi."
  end

  private
  def post_params
    params.require(:post).permit(:title, :article, :status, category_ids: [])
  end

  def set_post
    @post = Post.find(params[:id])
  end


end