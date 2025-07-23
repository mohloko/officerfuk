# app/controllers/visitors_controller.rb
class VisitorsController < ApplicationController
  before_action :logged_in_user
  before_action :set_building, only: [:index, :new, :create]
  before_action :set_visitor, only: [:show, :edit, :update, :destroy]

  def index
    @visitors = @building.visitors.includes([:foto_attachment, :documentos_attachments])
                        .order(:nome)
                        .page(params[:page])
                        .per(25)
    
    # Filtros opcionais
    @visitors = @visitors.por_apartamento(params[:apartamento]) if params[:apartamento].present?
    @visitors = @visitors.por_tipo(params[:tipo]) if params[:tipo].present?
  end

  def show
  end

  def new
    @visitor = @building.visitors.build
  end

  def create
    @visitor = @building.visitors.build(visitor_params)
    
    if @visitor.save
      flash[:success] = "Visitante cadastrado com sucesso!"
      redirect_to building_visitors_path(@building)
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @visitor.update(visitor_params)
      flash[:success] = "Visitante atualizado com sucesso!"
      redirect_to [@visitor.building, @visitor]
    else
      render :edit
    end
  end

  def destroy
    building = @visitor.building
    @visitor.destroy
    flash[:success] = "Visitante excluído com sucesso!"
    redirect_to building_visitors_path(building)
  end

  private

  def set_building
    @building = Building.find(params[:building_id])
  end

  def set_visitor
    @visitor = Visitor.find(params[:id])
  end

  def visitor_params
    params.require(:visitor).permit(:nome, :apartamento, :telefone1, :telefone2, 
                                   :email, :rg, :cpf, :tipo, :nascimento, 
                                   :foto, documentos: [])
  end
end
