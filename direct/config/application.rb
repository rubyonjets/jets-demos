module DirectDemo
  class Application < Jets::Application
    config.load_defaults 7.0
    config.project_name = "demo-direct"
    config.mode = "job"
  end
end
