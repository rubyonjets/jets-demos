require "spec_helper"

RSpec.describe OrdersJob do
  it "processes both records" do
    records = %w[42 43].map { |id| {"body" => JSON.generate(order_id: id)} }
    expect { described_class.perform_now(:handle, {"Records" => records}) }
      .to output("Order 42 totals 2400 cents\nOrder 43 totals 2500 cents\n").to_stdout
  end

  it "fails the batch if a message is missing the order ID" do
    records = [{"body" => "{}"}]
    expect { described_class.perform_now(:handle, {"Records" => records}) }.to raise_error(KeyError)
  end
end
