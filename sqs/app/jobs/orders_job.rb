class OrdersJob < ApplicationJob
  class_timeout 30
  sqs_event :generate_queue

  def handle
    event.fetch("Records").each do |record|
      payload = JSON.parse(record.fetch("body"))
      id = payload.fetch("order_id")
      raise ArgumentError, "Expected a numeric order ID" unless id.is_a?(String) && id.match?(/\A\d+\z/)

      puts "Received order #{id}"
    end
    nil
  end
end
