require "spec_helper"

RSpec.describe ReceiptJob do
  it "runs a direct invocation locally" do
    expect { described_class.perform_now(:deliver, {"order_id" => "42"}) }
      .to output("Preparing receipt for order 42\n").to_stdout
  end

  it "rejects a missing order ID" do
    expect { described_class.perform_now(:deliver, {}) }.to raise_error(KeyError)
  end
end
