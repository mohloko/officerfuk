# app/controllers/appointments_controller.rb
class AppointmentsController < ApplicationController
  before_action :logged_in_user
  before_action :set_building, only: [:index, :new, :create]
  before_action :set_appointment, only: [:show, :edit, :update, :destroy, :encerrar, :cancelar]

  def index
    @appointments = @building.appointments.includes(:visitor)
                      .recentes
                      .page(params[:page])
                      .per(25)
    
    # Filtros
    @appointments = @appointments.where(status: params[:status]) if params[:status].present?
    @appointments = @appointments.por_data(Date.parse(params[:data])) if params[:data].present?
    @appointments = @appointments.por_apartamento(params[:apartamento]) if params[:apartamento].present?
    @appointments = @appointments.por_visitante(params[:visitor_id]) if params[:visitor_id].present?
    
    # Estatísticas para o dashboard
    @stats = {
      total_hoje: @building.appointments.hoje.count,
      ativas: @building.appointments.ativas.count,
      encerradas_hoje: @building.appointments.hoje.encerradas.count,
      total_mes: @building.appointments.este_mes.count
    }
    
    # Visitantes para filtro
    @visitantes = @building.visitors.order(:nome)
  end

  def show
  end

  def new
    @appointment = @building.appointments.build
    @visitantes = @building.visitors.order(:nome)
    
    # Se vier um visitor_id, pré-seleciona
    if params[:visitor_id].present?
      @appointment.visitor_id = params[:visitor_id]
      @visitor = @building.visitors.find(params[:visitor_id])
    end
  end

  def create
    @appointment = @building.appointments.build(appointment_params)
    
    if @appointment.save
      flash[:success] = "Visita registrada com sucesso!"
      redirect_to building_appointments_path(@building)
    else
      @visitantes = @building.visitors.order(:nome)
      render :new
    end
  end

  def edit
    @visitantes = @building.visitors.order(:nome)
  end

  def update
    if @appointment.update(appointment_params)
      flash[:success] = "Visita atualizada com sucesso!"
      redirect_to [@appointment.building, @appointment]
    else
      @visitantes = @building.visitors.order(:nome)
      render :edit
    end
  end

  def destroy
    building = @appointment.building
    @appointment.destroy
    flash[:success] = "Visita excluída com sucesso!"
    redirect_to building_appointments_path(building)
  end
  
  def encerrar
    if @appointment.pode_encerrar?
      observacao = params[:observacao]
      if @appointment.encerrar!(observacao)
        flash[:success] = "Visita encerrada com sucesso!"
      else
        flash[:error] = "Erro ao encerrar visita."
      end
    else
      flash[:error] = "Esta visita não pode ser encerrada."
    end
    
    redirect_to [@appointment.building, @appointment]
  end
  
  def cancelar
    if @appointment.pode_cancelar?
      motivo = params[:motivo]
      if @appointment.cancelar!(motivo)
        flash[:success] = "Visita cancelada com sucesso!"
      else
        flash[:error] = "Erro ao cancelar visita."
      end
    else
      flash[:error] = "Esta visita não pode ser cancelada."
    end
    
    redirect_to [@appointment.building, @appointment]
  end

  private

  def set_building
    @building = Building.find(params[:building_id])
  end

  def set_appointment
    @appointment = Appointment.find(params[:id])
  end

  def appointment_params
    params.require(:appointment).permit(:visitor_id, :data_visita, :observacoes, 
                                 :apartamento_visitado, :autorizador, :status)
  end
end
