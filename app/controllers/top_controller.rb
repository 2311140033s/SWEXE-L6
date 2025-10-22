class TopController < ApplicationController
  def main
    @tweets = Tweet.order(created_at: :desc)
  end

  def login_form
    # just render login form
  end

  def login
    user = User.find_by(uid: params[:uid])
    if user&.authenticate(params[:password])
      session[:login_uid] = user.uid
      redirect_to root_path, notice: "ログインしました"
    else
      flash.now[:alert] = "ログイン失敗"
      render :login_form
    end
  end

  def logout
    session.delete(:login_uid)
    redirect_to root_path, notice: "ログアウトしました"
  end
end
