# Orders API

Look up an order and calculate a price from a JSON request. The sample catalog is in app/models/order.rb. No database or AWS credentials are needed to try it locally.

## Run locally

Use Ruby 3.4, Bundler, the [Jets](https://rubyonjets.com/) 7 preview CLI and the private Jets
7.0.0.alpha1 gem. From this directory, run the following.

    bundle install
    bundle exec rspec
    jets build --templates

Start the API.

    jets server -b 127.0.0.1 -p 8888

In another terminal, try a lookup and a quote.

    curl http://127.0.0.1:8888/orders/42
    curl -H 'Content-Type: application/json' -d '{"sku":"tee","quantity":2}' http://127.0.0.1:8888/orders/preview

Order 42 contains two mugs for 2,400 cents. The quote returns 5,000 cents.
Try an unknown order for a 404 or a negative quantity for a 422.
Edit `PRICES` and run the specs again. Quotes don't create orders.

## Deploy to a development account

Review the template in tmp/jets-go/demo-orders-api-dev/templates/stack.yml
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

Continue only if `demo-orders-api-dev-first` is available for this demo.

    jets deploy
    jets info

Append `/orders` to the Function URL from `jets info` and open it in a
browser. This demo is public by default. See [Function URL access](https://rubyonjets.com/docs/v7/debug/function-url/)
to require AWS credentials.

To clean up, check the account and stack with `jets info`. Once you
confirm it's your disposable stack, run `jets delete` in the same shell.

[Read the Jets 7 guide](https://rubyonjets.com/docs/v7/controllers/)
