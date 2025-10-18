ARG RUBY_VERSION=3.3.6
FROM ruby:${RUBY_VERSION}

WORKDIR /app

RUN apt-get update -qq  \
    && apt-get install -y nodejs npm \
    && npm install -g yarn \
    && apt-get install -y \
      chromium \
      chromium-driver \
    && rm -rf /var/lib/apt/lists/*

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .

CMD ["rails", "server", "-b", "0.0.0.0"]
