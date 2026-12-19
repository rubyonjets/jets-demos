# Jets 7 demos

Use [Jets](https://rubyonjets.com/) to run a Ruby API or try a single event. Each folder is a
complete app with its own Gemfile, lockfile, examples and tests. Copy
one folder into an empty repository to start your own project. Change
`config.project_name` in config/application.rb before deploying it.

**Private preview.** Use Ruby 3.4, Bundler, the Jets 7 CLI and the
private Jets 7.0.0.alpha1 gem. The preview gem must already be installed
or available in your local gem cache. No AWS credentials are needed to
run the tests.

    git clone https://github.com/rubyonjets/jets-demos.git
    cd jets-demos/orders-api
    bundle install
    bundle exec rspec
    jets server -b 127.0.0.1 -p 8888

In another terminal, run `curl http://127.0.0.1:8888/orders/42`.
Expect two mugs for 2,400 cents. Stop the server with Ctrl+C.

| Starter | What to try |
| --- | --- |
| [Orders API](orders-api/) | Look up an order and calculate a price from a JSON request. |
| [Orders API, worker and scheduler](orders/) | Run an API, an SQS consumer and a daily report in one app. |
| [Process SQS messages](sqs/) | Use one Ruby method to create a queue and process every record in a batch.. |
| [Schedule a weekday report](scheduled/) | Run a Ruby job at 09:00 UTC every Monday through Friday. |
| [Handle S3 uploads](s3/) | Read the size of an uploaded object from an EventBridge notification without downloading the file.. |
| [Invoke a Ruby job directly](direct/) | Prepare a receipt from an order ID without adding a queue or schedule. |
| [Render an HTML order page](order-page/) | Serve a pickup ticket with a controller and an ERB template. |

## Verify the examples

From the repository root, run `ruby bin/check` after installing the
bundles. It runs each app’s specs without deploying anything.

Each README covers the AWS steps and cleanup separately. Use a dedicated
development account. The S3 example also needs an existing bucket for
live use. The other examples have no external data dependencies.
