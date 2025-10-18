#!/bin/bash
set -e

rm -f tmp/pids/server.pid

echo "Checking gems..."
bundle check || bundle install --jobs=4 --retry=3

./bin/rails db:prepare

exec "$@"
