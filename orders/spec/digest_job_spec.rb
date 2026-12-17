require "spec_helper"

RSpec.describe DigestJob do
  it "uses the scheduled time" do
    tick = {"time" => "2026-01-05T09:00:00Z"}
    expect { described_class.perform_now(:perform, tick) }
      .to output("Report at 2026-01-05T09:00:00Z for 4900 cents\n").to_stdout
  end
end
