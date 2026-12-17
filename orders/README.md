# Orders API, worker and scheduler

Run an API, an SQS consumer and a daily report in one app. All three read the same two sample orders from app/models/order.rb. Each runs in a separate Lambda function.

## Run locally

Use Ruby 3.4, Bundler, the [Jets](https://rubyonjets.com/) 7 preview CLI and the private Jets
7.0.0.alpha1 gem. From this directory, run the following.

    bundle install
    bundle exec rspec
    jets build --templates

Start the API.

    jets server -b 127.0.0.1 -p 8888

From another terminal, run the following.

    curl http://127.0.0.1:8888/orders/42

Expect two mugs for 2,400 cents. Stop the server with Ctrl+C, run
`jets console` and try the other two entry points.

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

Review the template in tmp/jets-go/demo-orders-dev/templates/stack.yml
with the default development settings. Choose a unique suffix for
your own stack and verify your AWS account. AWS resources can incur
charges. Replace the profile and region with your own.

    export AWS_PROFILE=your-dev-profile
    export AWS_REGION=us-west-2
    export JETS_ENV=development
    export JETS_EXTRA=first
    aws sts get-caller-identity
    jets build --templates
    jets info

Continue only if `demo-orders-dev-first` is available for this demo.

    jets deploy
    jets info

Append `/orders` to the Function URL from `jets info` and open it in a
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
