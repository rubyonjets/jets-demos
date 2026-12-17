class OrdersController < ApplicationController
  def show
    @order_id = params[:id]
    return render plain: "Order not found", status: 404 unless @order_id == "42"

    @items = ["Coffee mug", "T-shirt"]
  end
end
