# Schedule a weekday report

Run a Ruby job at 09:00 UTC every Monday through Friday. Use the event time so retries refer to the same report.

## Run locally

Use Ruby 3.4, Bundler, the [Jets](https://rubyonjets.com/) 7 preview CLI and the private Jets
7.0.0.alpha1 gem. From this directory, run the following.

    bundle install
    bundle exec rspec
    jets build --templates

In `jets console`, simulate a Monday morning.

```ruby
DigestJob.perform_now(:perform, {"time" => "2026-01-05T09:00:00Z"})
```

Expect `Weekday report at 2026-01-05T09:00:00Z`. Replace the cron line
with `rate "1 day"` for a daily interval and rebuild the template.

## Deploy to a development account

Review the template in tmp/jets-go/demo-scheduled-dev/templates/stack.yml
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

Continue only if `demo-scheduled-dev-first` is available for this demo.

    jets deploy
    jets info

To try the report function without waiting, open it in the Lambda console
and use a test event with `{"time":"2026-01-05T09:00:00Z"}`. Check the function logs.

To clean up, check the account and stack with `jets info`. Once you
confirm it's your disposable stack, run `jets delete` in the same shell.

[Read the Jets 7 guide](https://rubyonjets.com/docs/v7/events/scheduled/)
