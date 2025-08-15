class CarsController < ApplicationController
  include CarsHelper
  before_action :logged_in_user

  def building_cars
    @building = Building.find(params[:building_id])
    @cars = Car.joins(:resident)
               .where(residents: { building_id: @building.id })
               .includes(:resident)
               .order(Arel.sql('residents.apartment + 0 ASC, residents.name ASC'))
    
    # Agrupa por apartamento para melhor visualização
    @cars_by_apartment = @cars.group_by { |car| car.resident.apartment }
  end

  def index
    @cars = Car.all
  end

  def new
    @car = Car.new
    @residents_grouped = residents_grouped_by_building
  end

  def create
    @car = Car.new(car_params)
    
    if @car.save
      flash[:success] = "Carro cadastrado com sucesso!"
      redirect_to cars_url
    else
      # Recarrega os dados necessários para o formulário em caso de erro
      @residents_grouped = residents_grouped_by_building
      render 'new', status: :unprocessable_entity
    end
  end

  def show
    @car = Car.find(params[:id])
  end

  def edit
    @car = Car.find(params[:id])
    @residents_grouped = residents_grouped_by_building
  end

  def update
    @car = Car.find(params[:id])
    
    if @car.update(car_params)
      flash[:success] = "Carro atualizado com sucesso!"
      redirect_to @car
    else
      @residents_grouped = residents_grouped_by_building
      render 'edit', status: :unprocessable_entity
    end
  end

  def destroy
    @car = Car.find(params[:id])
    @car.destroy
    flash[:success] = "Veículo excluído com sucesso!"
    redirect_to cars_url, status: :see_other
  end

  private

  def set_building
    @building = Building.find(params[:building_id])
  end


  def car_params
    params.require(:car).permit(:model, :color, :brand, :plate, :resident_id)
  end
end
