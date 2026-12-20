# Orders API, pickup tickets and jobs

<a href="https://rubyonjets.com/">
  <img src="https://img.boltops.com/tools/jets/brand/deploy-with-jets.png"
       alt="Deploy with Jets" width="164" height="48">
</a>

Look up an order as JSON, show its pickup ticket in a browser and process
it in an SQS worker. A scheduled job totals both sample orders daily.
All four examples use app/models/order.rb. No database is required.

## Run locally

Use Ruby 3.4, Bundler, the [Jets](https://rubyonjets.com/) 7 CLI and the
Jets 7.0.0.alpha1 gem. From this directory, run the following.

    bundle install
    bundle exec rspec

Start the API.

    jets server -b 127.0.0.1 -p 8888

In another terminal, try a lookup and a quote.

    curl http://127.0.0.1:8888/orders/42
    curl -H 'Content-Type: application/json' -d '{"sku":"tee","quantity":2}' http://127.0.0.1:8888/orders/preview

Order 42 contains two mugs for 2,400 cents. The quote for two T-shirts
totals 5,000 cents. Try a negative quantity for a 422 response.

Open the [pickup ticket](http://127.0.0.1:8888/orders/42/pickup) in a browser.
The ERB template in app/views/orders/pickup.html.erb shows the same order
as the JSON response. Try order 43 for a T-shirt or 99 for a 404.

## Run the worker and report

Stop the server with Ctrl+C, run `jets console` and try both jobs.

```ruby
message = {"body" => JSON.generate(order_id: "42")}
OrdersJob.perform_now(:handle, {"Records" => [message]})
DigestJob.perform_now(:perform, {"time" => "2026-01-05T09:00:00Z"})
```

Look for 2,400 cents in the order log and 4,900 cents in the report.
The API only reads and quotes orders. A separate producer sends messages
to the generated queue. Change one sample price and compare all three
results. Replace the sample data with durable storage before saving orders.

## Deploy to a development account

`JETS_ENV=dev` selects the deployment. In [config/application.rb](config/application.rb),
the Lambda functions set `RAILS_ENV=production` and `RACK_ENV=production`.
Local development and tests keep their own settings.

One deploy creates a public web function for JSON and HTML, an SQS queue
and worker, and a scheduled Lambda for the daily report.

Choose a unique suffix for your stack and verify your AWS account.
AWS resources can incur charges. Replace the profile and region with your own.

    export AWS_PROFILE=your-dev-profile
    export AWS_REGION=us-west-2
    export JETS_ENV=dev
    export JETS_PREVIEW=first
    aws sts get-caller-identity
    jets info

Continue only if `demo-orders-dev-first` is available for this demo.

    jets deploy
    jets info

Append `/orders/42` or `/orders/42/pickup` to the Function URL from `jets info` and open it in a
browser. This demo is public by default. See [Function URL access](https://rubyonjets.com/docs/v7/debug/function-url/)
to require AWS credentials.

In the SQS console, find the queue created by this stack and send
`{"order_id":"42"}`. Check the worker logs for order 42. Deleting the
stack removes the queue and any remaining messages.

To try the report function without waiting, open it in the Lambda console
and use a test event with `{"time":"2026-01-05T09:00:00Z"}`. Check the function logs.

To clean up, check the account and stack with `jets info`. Once you
confirm it's your disposable stack, run `jets delete` in the same shell.

[Read the Jets 7 guide](https://rubyonjets.com/docs/v7/jobs/)
