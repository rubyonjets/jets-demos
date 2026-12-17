Jets.application.configure do
  config.eager_load = true
  config.log_level = :info
  config.logging.event = false
  config.consider_all_requests_local = false
end
