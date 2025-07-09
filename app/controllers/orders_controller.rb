class OrdersController < ApplicationController
  before_action :logged_in_user
  before_action :get_building, only: [ :new, :create, :index, :delivered]

#  before_action :set_building
#  before_action :set_order , only: [ :index, :show, :edit, :update, :destroy]
#  scope :delivered, -> { where.not(delivered: nil) }


  def index
#    @orders = Order.all
    @orders = @building.orders.all.order("created_at ASC")

    @gates = @building.gates.where(kind: 'mail')



#    @undelivered_orders = Order.where(delivered: nil)
    @undelivered_orders = @building.orders.where(delivered: nil)

  end

  def delivered
#    @delivered_orders = Order.where.not(delivered: nil)
    @delivered_orders = @building.orders.where.not(delivered: nil)
  end

  def show
    @order = Order.find(params[:id])
  end

  def new
    @order = @building.orders.build


  end

  def mailbox
    @mailbox = @building.gates.where(kind: 'mail')
  end


def delivered
  @delivered_orders = Order.delivered
                          .where(building: @building)
                          .includes(:building)
  
  # Apply filters if present
  @delivered_orders = @delivered_orders.where("recipient ILIKE ?", "%#{params[:recipient]}%") if params[:recipient].present?
  @delivered_orders = @delivered_orders.where(apartment: params[:apartment]) if params[:apartment].present?
  @delivered_orders = @delivered_orders.where(mailbox: params[:mailbox]) if params[:mailbox].present?
  @delivered_orders = @delivered_orders.where("updated_at >= ?", params[:start_date]) if params[:start_date].present?
  @delivered_orders = @delivered_orders.where("updated_at <= ?", params[:end_date].to_date.end_of_day) if params[:end_date].present?
  
  # Kaminari pagination
  @delivered_orders = @delivered_orders.order(updated_at: :desc).page(params[:page]).per(25)
end

  def create
    @order = @building.orders.build(order_params)

    if @order.save
      flash[:info] = "Encomenda cadastrada!"
      redirect_to building_orders_path
    else
      render 'new'
    end
  end

  def edit
    @order = Order.find(params[:id])
   @buildings = Building.all
  end

  def update
    @order = Order.find(params[:id])
    if @order.update(order_params)
#      redirect_to buildings_orders_path, notice: "Encomenda entregue!"
      redirect_to buildings_path, notice: "Encomenda entregue!"
    else
      render 'edit'
    end
  end

  def destroy
    @order = Order.find(params[:id])
    @order.destroy
    flash[:success] = "Encomenda Excluída"
    redirect_to orders_url
  end



private

  def get_building
    @building = Building.find(params[:building_id])
  end


   def set_building
     @building = Building.find(params[:building_id])
   end

#    def set_order
#     #@order = @building.orders.find(params[:id])
#    end


  def order_params
    params.require(:order).permit(:name, :apartment, :recipient, :delivered, :mailbox)
  end


end
