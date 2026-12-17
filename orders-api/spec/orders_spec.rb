require "spec_helper"

RSpec.describe OrdersController, type: :controller do
  it "lists the sample orders" do
    get "/orders"
    expect(JSON.parse(response.body).pluck("id")).to eq(%w[42 43])
  end

  it "finds a single order" do
    get "/orders/42"
    expect(response.status).to eq(200)
    expect(JSON.parse(response.body).fetch("total_cents")).to eq(2400)
  end

  it "returns 404 for an unknown order" do
    get "/orders/99"
    expect(response.status).to eq(404)
  end

  def preview(values)
    event = {
      "version" => "2.0", "rawPath" => "/orders/preview",
      "headers" => {"host" => "localhost", "content-type" => "application/json"},
      "requestContext" => {"http" => {"method" => "POST", "sourceIp" => "127.0.0.1"}},
      "body" => JSON.generate(values)
    }
    Jets::Controller::FunctionUrl.new.call(event, {})
  end

  it "uses the catalog price even if the request supplies a total" do
    result = preview(sku: "tee", quantity: 2, total_cents: 1)
    expect(result.fetch(:statusCode)).to eq(200)
    expect(JSON.parse(result.fetch(:body)).fetch("total_cents")).to eq(5000)
  end

  it "rejects invalid quantities and unknown items" do
    expect(preview(sku: "tee", quantity: -1).fetch(:statusCode)).to eq(422)
    expect(preview(sku: "bike", quantity: 2).fetch(:statusCode)).to eq(422)
  end
end
