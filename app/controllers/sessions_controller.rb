# The new method renders the login form. It contains no logic itself, and simply renders the associated view (new.html.erb) that contains the login form HTML
class SessionsController < ApplicationController    
    # Renders the login form
    def new
    end

    # Handles login form submission
    def create
        # look up the user by the provided email
        user = User.find_by(email: params[:email])
        # authenticate the user, check password and status
        if user && user.authenticate(params[:password]) && user.status == "Active"
            # save user info in session for tracking login
            session[:user_id] = user.id
            session[:fname] = user.fname
            session[:is_admin] = user.is_admin
            
            # redirect based on user role
            if session[:is_admin]
                redirect_to admin_path, notice: "Logged in successfully!"
            else
                redirect_to userhome_path, notice: "Logged in successfully!"
            end
        elsif user && user.authenticate(params[:password]) && (user.status == "Suspended" || user.status == "Banned")
            flash.now[:error] = "Your account has been #{user.status.downcase}. Please contact support."
            # re-render the login form without redirecting (preserves flash message)
            render 'new'
        else
            # invalid login attempt
            flash.now[:error] = "Invalid email or password. Please try again."
            # re-render the login form without redirecting (preserves flash message)
            render 'new'
        end
    end

    # handles logging out the user
    def destroy
        # clear session info
        session[:user_id] = nil
        session[:fname] = nil
        session[:is_admin] = nil

        # redirect to home page with notice
        redirect_to root_path, notice: "Logged out successfully!"
    end
end