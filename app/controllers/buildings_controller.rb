class BuildingsController < ApplicationController
  before_action :logged_in_user

  def new
    @building = Building.all
  end

  def show
    @building = Building.find(params[:id])
    @contact = @building.contacts.build
    @order = @building.orders.build

  end

  def edit
        @building = Building.find(params[:id])

  end

  def update
      @building = Building.find(params[:id])
    if @building.update(building_params)
      flash[:success] = "Condominio Atualizado!"
      redirect_to @building
    else
      render 'edit'
    end
  end

  def new
    @building = Building.new
  end

  def create
    @building = Building.new(building_params)
     if @building.save
      flash[:info] = "Condominio cadastrado!"
#      render 'index'
#      redirect_to root_url
   redirect_to buildings_url


      else
        render 'new'
    end
  end

 def destroy
    @building = Building.find(params[:id])
    @building.destroy
    flash[:success] = "Condomínio Excluído"
    redirect_to buildings_url
end

  def index
    @buildings = Building.all
    @residents = Resident.all.order(Arel.sql("apartment + 0 ASC"))

  end


  private

  def building_params
    params.require(:building).permit(:name, :ramal)
  end


end
