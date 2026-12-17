class OrdersJob < ApplicationJob
  class_timeout 30
  sqs_event :generate_queue

  def handle
    event.fetch("Records").each do |record|
      payload = JSON.parse(record.fetch("body"))
      id = payload.fetch("order_id")
      order = Order.find(id)
      raise ArgumentError, "Unknown order" unless order

      puts "Order #{order.fetch(:id)} totals #{order.fetch(:total_cents)} cents"
    end
    nil
  end
end
