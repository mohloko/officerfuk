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

end
