class Order
  NAMES = {"mug" => "Coffee mug", "tee" => "T-shirt"}.freeze
  PRICES = {"mug" => 1200, "tee" => 2500}.freeze
  SAMPLES = {"42" => ["mug", 2], "43" => ["tee", 1]}.freeze

  def self.quote(sku, quantity)
    return unless PRICES.key?(sku) && quantity.is_a?(Integer) && quantity.between?(1, 100)

    {sku: sku, quantity: quantity, total_cents: PRICES.fetch(sku) * quantity}
  end

  def self.find(id)
    items = SAMPLES[id]
    quote(*items).merge(id: id) if items
  end

  def self.all
    SAMPLES.keys.map { |id| find(id) }
  end
end
