class ReceiptJob < ApplicationJob
  def deliver
    id = event.fetch("order_id")
    raise ArgumentError, "Expected a numeric order ID" unless id.is_a?(String) && id.match?(/\A\d+\z/)

    puts "Preparing receipt for order #{id}"
  end
end
