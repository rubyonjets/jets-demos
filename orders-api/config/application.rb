module OrdersapiDemo
  class Application < Jets::Application
    config.load_defaults 7.0
    config.project_name = "demo-orders-api"
    config.mode = "api"
    config.function.environment = Jets.ssm
  end
end
