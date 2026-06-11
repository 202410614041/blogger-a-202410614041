class PostsController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  before_action :set_user, except: [:index]
  before_action :set_post, only: %i[show edit update destroy]
  before_action :authorize_user!, only: %i[new create edit update destroy]
  before_action :authorize_view!, only: [:show]

  # Tüm postları listelediğin yer (Geri gidince buraya gelir)
  def index
    @posts = Post.visible_to(current_user)
  end

  # Sadece tek bir postu gösterdiğin yer
  def show
  end

  def new
    @post = @user.posts.new
  end

  def create
    @post = @user.posts.new(post_params)
    if @post.save
      redirect_to user_post_path(@user, @post)
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @post.update(post_params)
      redirect_to user_post_path(@user, @post)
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

  def set_user
    @user = User.friendly.find(params[:user_id])
  end

  def set_post
    @post = @user.posts.find(params[:id])
  end

  def authorize_user!
    redirect_to root_path, alert: t("posts.not_authorized") unless current_user == @user
  end

  def authorize_view!
    raise ActiveRecord::RecordNotFound unless @post.published? || current_user == @post.user || current_user&.admin?
  end
end
