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
end
