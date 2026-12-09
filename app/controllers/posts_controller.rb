class PostsController < ApplicationController
  # Guests can read the index; everything else requires sign-in
  before_action :authenticate_user!, only: [ :new, :create, :edit, :update, :destroy ]

  # Load the post for member actions, scoped to the current user (see set_post)
  before_action :set_post, only: [ :edit, :update, :destroy ]

  def new
    @post = Post.new
  end

  def create
    # Build through the association so user_id comes from the session, not params
    @post = current_user.posts.build(post_params)

    if @post.save
      redirect_to posts_path, notice: "Your secret has been shared."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @posts = Post.includes(:user).order(created_at: :desc)
  end

  def edit; end # @post is already loaded by set_post

  def update
    if @post.update(post_params)
      redirect_to posts_path, notice: "Your secret has been updated."
    else
      # 422 so Turbo re-renders the form with errors
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    # 303 See Other is required so Turbo follows the redirect after a DELETE
    redirect_to posts_path, notice: "Your secret has been deleted.", status: :see_other
  end

  private

  # Authorization: only look in the signed-in user's own posts.
  # Someone else's post id raises RecordNotFound, which Rails renders as a 404.
  def set_post
    @post = current_user.posts.find(params[:id])
  end

  # user_id is deliberately NOT permitted.
  def post_params
    params.require(:post).permit(:title, :body)
  end
end
