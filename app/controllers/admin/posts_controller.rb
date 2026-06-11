class Admin::PostsController < Admin::BaseController
  before_action :set_post, only: [:destroy]

  def index
    @posts = Post.includes(:user, :categories).order(created_at: :desc)
  end

  def destroy
    @post.destroy
    redirect_to admin_posts_path, notice: "Yazı silindi."
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end
end
