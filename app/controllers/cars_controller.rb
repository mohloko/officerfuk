class CarsController < ApplicationController
  before_action :logged_in_user
#, only: [:create, :destroy]

  def index
    @cars = Car.all

#    @car = Car.new(car_params)
  end

  def new
    @car = Car.new
    @residents = Resident.all
 #   @resident.cars.build

  end

  def create
    @car = Car.new(car_params)
    if @car.save
      flash[:info] = "Carro cadastrado!"
      redirect_to cars_url
    else
      render 'new'
    end


  end

  def destroy
    @car = Car.find(params[:id])
    @car.destroy
    flash[:success] = "Veículo Excluído"
    redirect_to cars_url, status: :see_other
end


private
  def car_params
    params.require(:car).permit(:model, :color, :brand, :plate, :resident_id)
  end


end
