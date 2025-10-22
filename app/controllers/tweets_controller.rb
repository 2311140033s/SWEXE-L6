class TweetsController < ApplicationController
  def index
    @tweets = Tweet.order(created_at: :desc)
  end

  def create
    unless current_user
      redirect_to root_path, alert: "ログインしてください" and return
    end
    t = current_user.tweets.build(message: params[:message])
    t.save
    redirect_to root_path
  end

  def destroy
    t = Tweet.find(params[:id])
    t.destroy
    redirect_to root_path
  end
end
