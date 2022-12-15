class SessionsController < ApplicationController
  def new
  end


  # Returns true if the given user is the current user.
  def current_user?(user)
    user && user == current_user
  end

  # Returns true if the user is logged in, false otherwise.
  def logged_in?
    !current_user.nil?
  end

  def create
    user = User.find_by(email: params[:session] [:email].downcase)
    if user && user.authenticate(params[:session][:password])
      # Log the user in and redirect to the user's show page.
      log_in user
      redirect_to buildings_url
    else
      flash[:danger] = 'Senha ou email inválido'
      render 'new'
    end
  end

  def destroy
    log_out
    redirect_to root_url
  end

end
