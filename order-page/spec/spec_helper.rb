ENV["JETS_TEST"] = "1"
ENV["JETS_ENV"] = "test"
ENV["AWS_EC2_METADATA_DISABLED"] = "true"

require "jets"
Jets.boot
require "jets/spec_helpers"
