### STEP 4: Dockerfile
# File: Dockerfile

FROM ruby:3.2.2
WORKDIR /app

COPY . .
RUN apt-get update -qq && apt-get install -y build-essential libpq-dev nodejs
RUN gem install bundler && bundle install

CMD ["rails", "server", "-b", "0.0.0.0"]
