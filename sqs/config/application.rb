module SqsDemo
  class Application < Jets::Application
    config.load_defaults 7.0
    config.project_name = "demo-sqs"
    config.mode = "job"
    config.function.environment = Jets.ssm
  end
end
