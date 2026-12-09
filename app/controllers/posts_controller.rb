class PostsController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create ]

  def new
    @post = Post.new
  end

  def create
    # Build through the association so user_id is set from the session,
    # never from form params (prevents impersonating another user)
    @post = current_user.posts.build(post_params)

    if @post.save
      redirect_to posts_path, notice: "Your secret has been shared."
    else
      # 422 is required for Turbo to re-render the form with errors
      render :new, status: :unprocessable_entity
    end
  end

  def index
    # includes(:user) avoids an N+1 query when we print author names
    @posts = Post.includes(:user).order(created_at: :desc)
  end

  private

  # Strong parameters: whitelist only what users may submit.
  # user_id is deliberately NOT permitted.
  def post_params
    params.require(:post).permit(:title, :body)
  end
end
