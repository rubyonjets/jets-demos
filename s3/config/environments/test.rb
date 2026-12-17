Jets.application.configure do
  config.eager_load = false
  config.cache_store = :null_store
end
