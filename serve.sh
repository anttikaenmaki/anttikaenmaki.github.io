#!/bin/sh
# Preview the site locally: build it with the Jekyll that GitHub Pages uses
# (3.10.0, pinned in Gemfile.lock through github-pages), serve it, and open
# it in the default browser once the first build is done. Jekyll rebuilds on
# every save, and LiveReload refreshes the open page. Ctrl-C stops the server.
#
# The browser opens http://127.0.0.1:4000/, the same server as
# http://localhost:4000/. The generated site goes to /tmp/homepage-site,
# outside Dropbox. _config.yml excludes this script from the published site.
#
# Usage: ./serve.sh [jekyll serve options], for example
#   ./serve.sh --future    also show posts dated after today

set -eu
cd "$(dirname "$0")"
exec bundle exec jekyll serve --livereload --open-url \
  --destination /tmp/homepage-site "$@"
