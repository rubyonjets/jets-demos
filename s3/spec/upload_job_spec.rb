require "spec_helper"

RSpec.describe UploadJob do
  it "reads the EventBridge notification without downloading the object" do
    upload = {
      "source" => "aws.s3", "detail-type" => "Object Created",
      "detail" => {
        "bucket" => {"name" => "replace-with-your-demo-bucket"},
        "object" => {"key" => "invoice.pdf", "size" => 512}
      }
    }
    expect { described_class.perform_now(:perform, upload) }.to output("Received 512 bytes\n").to_stdout
  end
end
