module SessionsHelper

# Logs in the given user
  def log_in(user)
    session[:user_id] = user.id
  end

  def current_user
    if session[:user_id]
      @current_user ||= User.find_by(id: session[:user_id])
    end
  end

  # returns true if the given user is the current user
  def current_user?(user)
    user == current_user
  end

  # returns true if the user is logged in falser otherwise
  def logged_in?
    !current_user.nil?
  end

  # store the url trying to be acessed
#  def store_location
 #   session[:forwarding_url] = request.original_url if request.get
#  end

# Logs out the current user.
def log_out
  session.delete(:user_id)
  @current_user = nil
end


end
