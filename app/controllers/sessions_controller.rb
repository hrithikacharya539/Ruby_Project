class SessionsController < ApplicationController
  def new
    # renders login form
  end

  def create
    user = User.find_by(email: params[:email])

    if params[:password].blank?
      flash.now[:alert] = "Password cannot be blank."
      render :new, status: :unprocessable_entity
    elsif user && user.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to root_path, notice: "Logged in successfully!"
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Logged out successfully!"
  end
end
