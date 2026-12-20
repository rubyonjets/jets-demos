module OrdersDemo
  class Application < Jets::Application
    config.load_defaults 7.0
    config.project_name = "demo-orders"
    config.mode = "api"
    config.function.environment = Jets.ssm.merge("RAILS_ENV" => "production", "RACK_ENV" => "production")
  end
end
