class ResidentsController < ApplicationController

  before_action :logged_in_user

  def index
#    @residents = Resident.all
    @buildings = Building.all
#    @residents =  Resident.where(:building_id => '1')
    @residents = Resident.order(:name).page(params[:page]).per(100)
  end



  def show
    @resident = Resident.find(params[:id])
#    @resident.cars.build
#    @car = @resident.cars.new(car_id: @car.id)
#    @car = @resident.car.create(car_params)
#    @car = @resident.car.create(car_params)
  end

  def new
    @resident = Resident.new
    @resident.cars.build
    @buildings = Building.all
#    @cars = @resident.build_cars
#    @car = Car.new(car_params)


  end

  def create
    @resident = Resident.new(resident_params)
#   @resident.cars.build
    @buildings = Building.all
#    @cars = @resident.build_cars
#    @car = @resident.car.create(car_params)


#    @condominium = Condominium.find(params[:condominium_id][:condominium)
#   @group.users.create(params[:user])
    if @resident.save
      flash[:info] = "Morador cadastrado!"
#      redirect_to
      redirect_to residents_url
    else
      render 'new'
    end
  end

  def edit
    @resident = Resident.find(params[:id])
    @buildings = Building.all
#    @resident.cars.build


  end

  def update
    @resident = Resident.find(params[:id])
    if @resident.update(resident_params)
      flash[:success] = "Morador atualizado!"
      redirect_to @resident
    else
      render 'edit'
    end
  end

  def destroy
    @resident = Resident.find(params[:id])
    @resident.destroy
    flash[:success] = "Morador Excluído"
    redirect_to residents_url
  end



private

  def resident_params
    params.require(:resident).permit(:id, :apartment, :name, :rg, :cpf, :workphone, :homephone, :mobile, :type, :resident_id, :building_id, :birthdate, :tipo, :email,
                                    cars_attributes: [:id, :model, :color, :brand, :plate])
  end


end
