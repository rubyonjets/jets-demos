require "spec_helper"

RSpec.describe DigestJob do
  it "uses the scheduled time" do
    tick = {"time" => "2026-01-05T09:00:00Z"}
    expect { described_class.perform_now(:perform, tick) }
      .to output("Weekday report at 2026-01-05T09:00:00Z\n").to_stdout
  end
end
