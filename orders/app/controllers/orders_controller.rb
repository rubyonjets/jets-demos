class OrdersController < ApplicationController
  # The preview only calculates a price. It never writes an order or uses a session.
  skip_forgery_protection only: :preview

  def index
    render json: Order.all
  end

  def show
    order = Order.find(params[:id])
    return render json: {error: "Order not found"}, status: 404 unless order

    render json: order
  end

  def pickup
    @order = Order.find(params[:id])
    return render plain: "Order not found", status: 404 unless @order

    render "orders/pickup", layout: false, formats: [:html]
  end

  def preview
    quote = Order.quote(params[:sku], params[:quantity])
    return render json: {error: "Send mug or tee and a quantity from 1 to 100"}, status: 422 unless quote

    render json: quote
  end
end
