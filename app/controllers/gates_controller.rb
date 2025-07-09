class GatesController < ApplicationController
  before_action :logged_in_user
  before_action :set_gate, only: [:show,]
  before_action :get_building, only: [ :new, :create,]


  def activate_relay
    @gate = Gate.find(params[:id])
    
    begin
      # Load the script file
      require_relative '../../lib/gate_control'
      
      controller = GateController.new(
        @gate.address,
        @gate.model,
        @gate.device,
        @gate.relay
      )
      
      result = controller.execute
      
      render json: { 
        status: 'success', 
        message: 'Relé acionado com sucesso!',
        response: result
      }
    rescue => e
      render json: { 
        status: 'error', 
        message: e.message 
      }, status: :unprocessable_entity
    end
  end

######
 def mail_gates
    @gates = @building.gates.where(kind: 'mail')
    render 'mail_gates' # This will render app/views/gates/mail_gates.html.erb
  end
####

  # GET /gates
  # GET /gates.json
  def index
    @building = Building.find(params[:building_id])
    @gates = @building.gates
  end

  # GET /gates/1
  # GET /gates/1.json
  def show
  end

  def mail
    @building = Building.find(params[:building_id])
    @gates = @building.gates.where(kind: 'mail')
    render 'mail_gates' # This will render app/views/gates/mail_gates.html.erb
  end


  # GET /gates/new
  def new
    @gate = @building.gates.build
  end

  # GET /gates/1/edit
  def edit
    @gate = Gate.find(params[:id])
    @buildings = Building.all
  end

  # POST /gates
  # POST /gates.json
  def create
#    @gate = Gate.new(gate_params)
@gate = @building.gates.build(gate_params)

    respond_to do |format|
      if @gate.save
        format.html { redirect_to @gate, notice: 'Gate was successfully created.' }
        format.json { render :show, status: :created, location: @gate }
      else
        format.html { render :new }
        format.json { render json: @gate.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /gates/1
  # PATCH/PUT /gates/1.json
  def update
@gate = Gate.find(params[:id])

    respond_to do |format|
      if @gate.update(gate_params)
        format.html { redirect_to @gate, notice: 'Gate was successfully updated.' }
        format.json { render :show, status: :ok, location: @gate }
      else
        format.html { render :edit }
        format.json { render json: @gate.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /gates/1
  # DELETE /gates/1.json
  def destroy
    @gate.destroy
    respond_to do |format|
      format.html { redirect_to gates_url, notice: 'Gate was successfully destroyed.' }
      format.json { head :no_content }
    end
  end


  private

  def get_building
    @building = Building.find(params[:building_id])
  end

    # Use callbacks to share common setup or constraints between actions.
    def set_gate
      @gate = Gate.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def gate_params
      params.require(:gate).permit(:name, :address, :device, :model, :relay, :building_id)
    end
end
