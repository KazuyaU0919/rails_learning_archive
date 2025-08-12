FROM ruby:3.3

# NodeとYarnを入れる
RUN apt-get update -qq && \
    apt-get install -y nodejs yarn postgresql-client

WORKDIR /app

COPY Gemfile* ./
RUN bundle install

COPY . .

# portsは3000でExpose
EXPOSE 3000

# dev server起動
CMD ["bin/dev"]
