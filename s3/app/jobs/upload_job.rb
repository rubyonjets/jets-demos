class UploadJob < ApplicationJob
  s3_event "replace-with-your-demo-bucket", via: :eventbridge

  def perform
    s3_objects.each do |object|
      puts "Received #{object.fetch("size")} bytes"
    end
    nil
  end
end
