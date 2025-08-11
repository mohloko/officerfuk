class OrdersController < ApplicationController
  before_action :logged_in_user
  before_action :get_building, only: [:new, :create, :index, :delivered]
  before_action :set_order, only: [:show, :edit, :update, :destroy]

  def index
    @orders = @building.orders.all.order("created_at ASC")
    @gates = @building.gates.where(kind: 'mail')
    @undelivered_orders = @building.orders.where(delivered: nil)
  end

  def delivered
    @delivered_orders = @building.orders.where.not(delivered: nil).order("updated_at DESC")
  end

  def show
  end

  def new
    @order = @building.orders.build
    # Dados para o formulário
    @mail_gates = @building.gates.where(kind: 'mail')
    @occupied_mailboxes = @building.orders.where(delivered: nil).pluck(:mailbox)
    @available_gates = @mail_gates.reject { |gate| @occupied_mailboxes.include?(gate.name) }
  end

  def create
    @order = @building.orders.build(order_params)

    if @order.save
      flash[:success] = "Encomenda cadastrada com sucesso!"
      redirect_to building_orders_path(@building)
    else
      # Recarregar dados para o formulário em caso de erro
      @mail_gates = @building.gates.where(kind: 'mail')
      @occupied_mailboxes = @building.orders.where(delivered: nil).pluck(:mailbox)
      @available_gates = @mail_gates.reject { |gate| @occupied_mailboxes.include?(gate.name) }
      
      flash.now[:danger] = "Erro ao cadastrar encomenda. Verifique os dados."
      render 'new'
    end
  end

  def edit
    # O building já está disponível através do @order
    @building = @order.building
    
    # Dados para o formulário de edição
    @mail_gates = @building.gates.where(kind: 'mail')
    @occupied_mailboxes = @building.orders
                                   .where(delivered: nil)
                                   .where.not(id: @order.id)
                                   .pluck(:mailbox)
    @available_gates = @mail_gates.reject { |gate| 
      @occupied_mailboxes.include?(gate.name) && gate.name != @order.mailbox 
    }
  end

  def update
    # Verificar se está marcando como entregue
    was_undelivered = @order.delivered.blank?
    
    if @order.update(order_params)
      if was_undelivered && @order.delivered.present?
        flash[:success] = "Encomenda marcada como entregue!"
        redirect_to building_orders_path(@order.building)
      else
        flash[:success] = "Encomenda atualizada com sucesso!"
        redirect_to building_orders_path(@order.building)
      end
    else
      @building = @order.building
      
      # Recarregar dados para o formulário em caso de erro
      @mail_gates = @building.gates.where(kind: 'mail')
      @occupied_mailboxes = @building.orders
                                     .where(delivered: nil)
                                     .where.not(id: @order.id)
                                     .pluck(:mailbox)
      @available_gates = @mail_gates.reject { |gate| 
        @occupied_mailboxes.include?(gate.name) && gate.name != @order.mailbox 
      }
      
      flash.now[:danger] = "Erro ao atualizar encomenda."
      render 'edit'
    end
  end

  def destroy
    building = @order.building
    @order.destroy
    flash[:success] = "Encomenda excluída com sucesso!"
    redirect_to building_orders_path(building)
  end

  private

  def get_building
    @building = Building.find(params[:building_id])
  end

  def set_order
    @order = Order.find(params[:id])
  end

  def order_params
    params.require(:order).permit(:name, :apartment, :recipient, :delivered, :mailbox)
  end
end
