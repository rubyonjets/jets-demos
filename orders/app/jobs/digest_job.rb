class DigestJob < ApplicationJob
  rate "1 day"

  def perform
    time = event.fetch("time")
    total = Order.all.sum { |order| order.fetch(:total_cents) }
    puts "Report at #{time} for #{total} cents"
  end
end
