module OrderpageDemo
  class Application < Jets::Application
    config.load_defaults 7.0
    config.project_name = "demo-order-page"
    config.mode = "api"
    config.function.environment = Jets.ssm
  end
end
