# Process SQS messages

Use one Ruby method to create a queue and process every record in a batch.

## Run locally

Use Ruby 3.4, Bundler, the [Jets](https://rubyonjets.com/) 7 preview CLI and the private Jets
7.0.0.alpha1 gem. From this directory, run the following.

    bundle install
    bundle exec rspec
    jets build --templates

In `jets console`, run the following.

```ruby
records = %w[42 43].map { |id| {"body" => JSON.generate(order_id: id)} }
OrdersJob.perform_now(:handle, {"Records" => records})
```

Expect one log line per order. A bad message raises an exception and can
cause the entire batch to run again. Make any real side effect safe to
repeat. Use a disposable queue and valid messages for this demo.

## Deploy to a development account

Review the template in tmp/jets-go/demo-sqs-dev/templates/stack.yml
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

Continue only if `demo-sqs-dev-first` is available for this demo.

    jets deploy
    jets info

In the SQS console, find the queue created by this stack and send
`{"order_id":"42"}`. Check the worker logs for order 42. Deleting the
stack removes the queue and any remaining messages.

To clean up, check the account and stack with `jets info`. Once you
confirm it's your disposable stack, run `jets delete` in the same shell.

[Read the Jets 7 guide](https://rubyonjets.com/docs/v7/events/sqs/)
