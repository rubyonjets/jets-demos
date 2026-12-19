module S3Demo
  class Application < Jets::Application
    config.load_defaults 7.0
    config.project_name = "demo-s3"
    config.mode = "job"
    config.function.environment = Jets.ssm
  end
end
