class ProfilesController < ApplicationController
  before_action :authenticate_user!, except: [:show]
  before_action :set_user
  before_action :authorize_user!, only: [:new, :create, :edit, :update]
  before_action :set_profile, only: [:show, :edit, :update]

  def show
    if @profile.nil?
      if current_user == @user
        redirect_to new_user_profile_path(@user)
      else
        redirect_to root_path, alert: t("profiles.no_profile")
      end
    end
  end

  def new
    redirect_to edit_user_profile_path(@user) and return if @user.profile.present?

    @profile = @user.build_profile
  end

  def create
    @profile = @user.build_profile(profile_params)
    if @profile.save
      redirect_to user_profile_path(@user), notice: t("profiles.created")
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    redirect_to new_user_profile_path(@user) if @profile.nil?
  end

  def update
    if @profile.nil?
      redirect_to new_user_profile_path(@user) and return
    end

    if @profile.update(profile_params)
      redirect_to user_profile_path(@user), notice: t("profiles.updated")
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.friendly.find(params[:user_id])
  end

  def set_profile
    @profile = @user.profile
  end

  def authorize_user!
    redirect_to root_path, alert: t("profiles.not_authorized") unless current_user == @user
  end

  def profile_params
    params.require(:profile).permit(:bio, :github, :twitter, :linkedin, :image)
  end
end
