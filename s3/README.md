# Handle S3 uploads

<a href="https://rubyonjets.com/">
  <img src="https://img.boltops.com/tools/jets/brand/deploy-with-jets.png"
       alt="Deploy with Jets" width="164" height="48">
</a>

Read the size of an uploaded object from an EventBridge notification without downloading the file.

## Run locally

Use Ruby 3.4, Bundler, the [Jets](https://rubyonjets.com/) 7 CLI and the
Jets 7.0.0.alpha1 gem. From this directory, run the following.

    bundle install
    bundle exec rspec

In `jets console`, simulate an upload.

```ruby
detail = {"bucket" => {"name" => "example-uploads"}, "object" => {"key" => "invoice.pdf", "size" => 512}}
UploadJob.perform_now(:perform, {"source" => "aws.s3", "detail-type" => "Object Created", "detail" => detail})
```

Expect `Received 512 bytes`. Before deploying, replace the example
bucket in app/jobs/upload_job.rb with a dedicated development bucket
in the same account and region. Enable EventBridge for that bucket.
Jets checks the bucket before deployment. This demo leaves the bucket
and its objects in your account. Avoid sending uploads to the same
bucket from this job, which can create a loop.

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

Continue only if `demo-s3-dev-first` is available for this demo.

    jets deploy
    jets info

Upload a small test file to the configured bucket and check the function
logs for its size. Remove your test file when done.

To clean up, check the account and stack with `jets info`. Once you
confirm it's your disposable stack, run `jets delete` in the same shell.

[Read the Jets 7 guide](https://rubyonjets.com/docs/v7/events/s3/)
