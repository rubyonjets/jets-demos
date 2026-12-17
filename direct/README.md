# Invoke a Ruby job directly

Prepare a receipt from an order ID without adding a queue or schedule. This example logs the receipt and never sends email.

## Run locally

Use Ruby 3.4, Bundler, the [Jets](https://rubyonjets.com/) 7 preview CLI and the private Jets
7.0.0.alpha1 gem. From this directory, run the following.

    bundle install
    bundle exec rspec
    jets build --templates

In `jets console`, run the following.

```ruby
ReceiptJob.perform_now(:deliver, {"order_id" => "42"})
```

Expect `Preparing receipt for order 42`. You can also use
`perform_later` in your app. It runs synchronously on your machine and
invokes Lambda asynchronously from a deployed function.

## Deploy to a development account

Review the template in tmp/jets-go/demo-direct-dev/templates/stack.yml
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

Continue only if `demo-direct-dev-first` is available for this demo.

    jets deploy
    jets info

To try the receipt function without waiting, open it in the Lambda console
and use a test event with `{"order_id":"42"}`. Check the function logs.

To clean up, check the account and stack with `jets info`. Once you
confirm it's your disposable stack, run `jets delete` in the same shell.

[Read the Jets 7 guide](https://rubyonjets.com/docs/v7/events/async/)
