class CarsController < ApplicationController
  before_action :logged_in_user, only: [:create, :destroy]

  def index
    @cars = Car.all
#    @car = Car.new(car_params)
  end

  def new
#    @car = Car.new
#    @buildings = Building.all
 #   @resident.cars.build

  end

  def create
    @car = Car.new(car_params)
  end

  def destroy
    @car = Car.find(params[:id])
    @car.destroy
    flash[:success] = "Veículo Excluído"
    redirect_to cars_url
end


private
  def car_params
    params.require(:car).permit(:model, :color, :brand, :plate)
  end


end
