class DigestJob < ApplicationJob
  cron "0 9 ? * MON-FRI *"

  def perform
    time = event.fetch("time")
    puts "Weekday report at #{time}"
  end
end
