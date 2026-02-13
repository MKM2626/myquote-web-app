class ApplicationController < ActionController::Base
  # makes these methods available in views as well
  helper_method :current_user, :logged_in?, :is_administrator?

  # returns the currently logged-in user or nil if none
  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  # returns true if there is a user logged in
  def logged_in?
    current_user.present?
  end

  # returns true if the current session belongs to an admin
  def is_administrator?
    session[:is_admin]
  end

  # ensures a user is logged in before accessing certain pages
  def require_login
    unless logged_in?
      flash[:error] = "You must log in to access this resource"
      redirect_to login_path
    end
  end

  # ensures the current user is an administrator
  def require_admin
    unless logged_in? && is_administrator?
      flash[:error] = "You are not authorized to access this resource"
      redirect_to root_path
    end
  end

  # ensures the current user is either the owner of the record or an admin
  def correct_user_or_admin(record_user_id = nil)
    # Use provided ID, or default to @user.id if editing a user
    record_user_id ||= @user&.id
    unless logged_in? && (current_user.id == record_user_id || is_administrator?)
      flash[:error] = "You are not authorized to access this resource"
      redirect_to root_path
    end
  end
end
