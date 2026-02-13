class UsersController < ApplicationController
  # Set the @user object for show, edit, update, destroy actions
  before_action :set_user, only: %i[ show edit update destroy ]
  # Require login for all actions except new and create
  before_action :require_login, except: [:new, :create]
  # Only allow the correct user or an admin to edit, update, or destroy
  before_action :correct_user_or_admin, only: [:edit, :update, :destroy]

  # GET /users or /users.json
  def index
    if logged_in? && is_administrator?
      # admin sees all users 
      @users = User.all
    elsif logged_in? && !is_administrator?
      # users redirected to their home page 
      redirect_to userhome_path
    else
      # not logged in, show error, redirected to home page 
      flash[:error] = "You are not authorised to access this resource"
      redirect_to login_path
    end
  end

  # GET /users/1 or /users/1.json
  def show
    # optionally restrict show to self or admin:
    unless current_user == @user || is_administrator?
      flash[:error] = "You are not authorised to view this user"
      redirect_to root_path
    end
  end

  # GET /users/new
  def new
    # render form for creating a new user
    @user = User.new
  end

  # GET /users/1/edit
  def edit
    # Edit page uses the @user set in set_user
  end

  # POST /users or /users.json
  def create
    @user = User.new(user_params)

    respond_to do |format|
      if @user.save
        # Successfully created
        if logged_in? && is_administrator?
          # admin created a new account, redirected to manage users
          format.html { redirect_to users_path, notice: "User account successfully created." }
        else
          # Regular signup, redirected to login
          format.html { redirect_to login_path, notice: "Sign up successful. Please log in." }
        end
        format.json { render :show, status: :created, location: @user }
      else
        # Validation errors
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /users/1 or /users/1.json
  def update
    respond_to do |format|
      if @user.update(user_params)
        # Successful update
        format.html { redirect_to user_url(@user), notice: "User was successfully updated." }
        format.json { render :show, status: :ok, location: @user }
      else
        # Validation errors
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /users/1 or /users/1.json
  def destroy
    @user.destroy
    # If current user deleted self, log them out
    session[:user_id] = nil if current_user == @user

    respond_to do |format|
      if is_administrator?
        # Admin deleted some user
        format.html { redirect_to users_path, notice: "User was successfully deleted." }
      else 
        # User deleted their own account
        session[:user_id] = nil
        format.html { redirect_to root_path, notice: "Your account was successfully deleted." }
      end 
        
      format.json { head :no_content }
    end
  end

  private

    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def user_params
      params.require(:user).permit(:fname, :lname, :email, :password, :is_admin, :status)
    end
end
