module OrdersHelper

def current_order
  @current_user ||= Order.find_by_id!(order[:order_id])
end
#helper_method :current_user

end
