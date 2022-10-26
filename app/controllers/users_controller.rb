class UsersController < ApplicationController
  before_action :logged_in_user

  def new
   @user = User.new
  end

  def edit
  end


private

def user_params
  params.require(:user).permit(:name)
end

# BEFORE FILTERS
# Cofirms a logged in user

#def logged_in_user
#  unless logged_in?
 #   flash[:danger] = "Realize o login primeiro!"
  #  redirect_to login_url
#  end
#end


end
