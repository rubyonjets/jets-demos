require "spec_helper"

RSpec.describe OrdersController, type: :controller do
  it "renders the order and both items" do
    get "/orders/42"
    expect(response.status).to eq(200)
    expect(response.body).to include("Order 42", "Coffee mug", "T-shirt")
  end

  it "returns 404 for a missing order" do
    get "/orders/43"
    expect(response.status).to eq(404)
  end
end
