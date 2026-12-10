#!/usr/bin/env bash
# exit on error
set -o errexit

bundle install
bundle exec rails assets:precompile
bundle exec rails assets:clean

# Если используешь бесплатный план Render, миграции нужно делать здесь:
bundle exec rails db:migrate