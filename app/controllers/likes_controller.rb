class LikesController < ApplicationController
  def create
    tweet = Tweet.find(params[:tweet_id])
    user = current_user
    if user
      tweet.like(user)
    end
    redirect_to root_path
  end

  def destroy
    like = Like.find(params[:id])
    like.destroy if current_user && like.user_id == current_user.id
    redirect_to root_path
  end
end
