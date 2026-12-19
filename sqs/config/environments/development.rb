Jets.application.configure do
  config.cache_classes = false
  config.eager_load = false
  config.logging.event = false # can be useful for CloudWatch
end
