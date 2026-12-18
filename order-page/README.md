# Render an HTML order page

Serve a pickup ticket from an API app with one plain ERB template. The
controller needs no database or JavaScript build.

## Run locally

Use Ruby 3.4, Bundler, the [Jets](https://rubyonjets.com/) 7 preview CLI and the private Jets
7.0.0.alpha1 gem. From this directory, run the following.

    bundle install
    bundle exec rspec
    jets build --templates

Start the server.

    jets server -b 127.0.0.1 -p 8888

Open [order 42](http://127.0.0.1:8888/orders/42) in a browser. Expect
a pickup ticket listing a coffee mug and a T-shirt. Change the items in
app/controllers/orders_controller.rb or edit app/views/orders/show.html.erb.
Use a different order number to check the missing order response.

## Deploy to a development account

Review the template in tmp/jets-go/demo-order-page-dev/templates/stack.yml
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

Continue only if `demo-order-page-dev-first` is available for this demo.

    jets deploy
    jets info

Append `/orders/42` to the Function URL from `jets info` and open it in a
browser. This demo is public by default. See [Function URL access](https://rubyonjets.com/docs/v7/debug/function-url/)
to require AWS credentials.

To clean up, check the account and stack with `jets info`. Once you
confirm it's your disposable stack, run `jets delete` in the same shell.

[Read the Jets 7 guide](https://rubyonjets.com/docs/v7/views/)
