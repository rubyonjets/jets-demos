# Schedule a weekday report

<a href="https://rubyonjets.com/">
  <img src="https://img.boltops.com/tools/jets/brand/deploy-with-jets.png"
       alt="Deploy with Jets" width="164" height="48">
</a>

Run a Ruby job at 09:00 UTC every Monday through Friday. Use the event time so retries refer to the same report.

## Run locally

Use Ruby 3.4, Bundler, the [Jets](https://rubyonjets.com/) 7 CLI and the
Jets 7.0.0.alpha1 gem. From this directory, run the following.

    bundle install
    bundle exec rspec

In `jets console`, simulate a Monday morning.

```ruby
DigestJob.perform_now(:perform, {"time" => "2026-01-05T09:00:00Z"})
```

Expect `Weekday report at 2026-01-05T09:00:00Z`. Replace the cron line
with `rate "1 day"` for a daily interval and rerun the spec.

## Deploy to a development account

`JETS_ENV=dev` selects the deployment. In [config/application.rb](config/application.rb),
the Lambda functions set `RAILS_ENV=production` and `RACK_ENV=production`.
Local development and tests keep their own settings.

Choose a unique suffix for your stack and verify your AWS account.
AWS resources can incur charges. Replace the profile and region with your own.

    export AWS_PROFILE=your-dev-profile
    export AWS_REGION=us-west-2
    export JETS_ENV=dev
    export JETS_PREVIEW=first
    aws sts get-caller-identity
    jets info

Continue only if `demo-scheduled-dev-first` is available for this demo.

    jets deploy
    jets info

To try the report function without waiting, open it in the Lambda console
and use a test event with `{"time":"2026-01-05T09:00:00Z"}`. Check the function logs.

To clean up, check the account and stack with `jets info`. Once you
confirm it's your disposable stack, run `jets delete` in the same shell.

[Read the Jets 7 guide](https://rubyonjets.com/docs/v7/events/scheduled/)
