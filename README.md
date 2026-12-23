# Jets 7 demos

<a href="https://rubyonjets.com/">
  <img src="https://img.boltops.com/tools/jets/brand/deploy-with-jets.png"
       alt="Deploy with Jets" width="164" height="48">
</a>

Use [Jets](https://rubyonjets.com/) to run a Ruby API or try a single event. Each folder is a
complete app with its own Gemfile, lockfile, examples and tests. Copy
one folder into an empty repository to start your own project. Change
`config.project_name` in config/application.rb before deploying it.

Use Ruby 3.4 and Bundler. [Install the Jets 7 CLI](https://rubyonjets.com/docs/v7/install/)
to run the local server. Bundler installs the [Jets 7 release candidate](https://rubyonjets.com/docs/v7/releases/)
from RubyGems. You can run the tests without AWS credentials.

    git clone https://github.com/rubyonjets/jets-demos.git
    cd jets-demos/orders
    bundle install
    bundle exec rspec
    jets server -b 127.0.0.1 -p 8888

In another terminal, run `curl http://127.0.0.1:8888/orders/42`.
Expect two mugs for 2,400 cents. Stop the server with Ctrl+C.

| Starter | What to try |
| --- | --- |
| [Orders](orders/) | Serve JSON and HTML, process an SQS message and run a daily report in one app. |
| [Process SQS messages](sqs/) | Use one Ruby method to create a queue and process every record in a batch. |
| [Schedule a weekday report](scheduled/) | Run a Ruby job at 09:00 UTC every Monday through Friday. |
| [Handle S3 uploads](s3/) | Read the size of an uploaded object from an EventBridge notification without downloading the file. |
| [Invoke a Ruby job directly](direct/) | Prepare a receipt from an order ID without adding a queue or schedule. |

## Verify the examples

From the repository root, run `ruby bin/check` after installing the
bundles. It runs each app’s specs without deploying anything.

Run `ruby bin/check-generator` to compare all five demos against fresh
API and job starters. It runs `jets new` in a temporary directory, skips
Git and bundle installation, and reports differences without editing
the demos. It checks framework defaults, shared dependencies, base
classes and the health route. The demos supply their own code and routes,
pin the framework gem and omit the debugger and database.

## Deployment and runtime

Use `JETS_ENV=dev` for the examples. The deployed functions run with
`RAILS_ENV=production` and `RACK_ENV=production` even on the dev stack.
Set `JETS_ENV=prod` for a separate production deployment. For the orders
API, [set the web signing key](https://rubyonjets.com/docs/v7/deploy/#set-the-web-signing-key)
before deploying to prod.

With sibling `jets-cli` and `jets7` checkouts the check uses
`../jets-cli/bin/jets` and `../jets7/Gemfile`. Otherwise it uses the Jets
CLI on your PATH and its generator. To select a local build explicitly,
set both paths when you run the check.

    JETS_CLI=/path/to/jets JETS_FRAMEWORK_GEMFILE=/path/to/jets7/Gemfile ruby bin/check-generator

Each README covers the AWS steps and cleanup separately. Use a dedicated
development account. The S3 example also needs an existing bucket for
live use. The other examples have no external data dependencies.
