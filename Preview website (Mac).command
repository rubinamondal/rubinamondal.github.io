#!/bin/bash
# Double-click this file to preview the website on this Mac.
# The first time, it installs Ruby and the website tools (about 15 minutes).
# After that it starts in a few seconds. Keep the Terminal window open while you work.
cd "$(dirname "$0")" || exit 1

fail() {
  echo
  echo "Something went wrong while setting up. Take a screenshot of this window"
  echo "and send it to whoever helps with the website."
  read -r -p "Press Enter to close."
  exit 1
}

use_ruby() {
  for d in /opt/homebrew/opt/ruby/bin /usr/local/opt/ruby/bin; do
    if [ -x "$d/ruby" ]; then export PATH="$d:$PATH"; return 0; fi
  done
  return 1
}

if ! use_ruby; then
  echo "Ruby is not on this Mac yet. Installing it now. This happens only once."
  if ! command -v brew >/dev/null && [ ! -x /opt/homebrew/bin/brew ] && [ ! -x /usr/local/bin/brew ]; then
    echo
    echo "First, Homebrew (a free installer). It will ask for your Mac password:"
    echo "type it and press Enter. Nothing shows while you type; that's normal."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" || fail
  fi
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [ -x "$b" ]; then eval "$("$b" shellenv)"; fi
  done
  brew install ruby || fail
  use_ruby || fail
fi

export BUNDLE_GEMFILE="$PWD/preview/Gemfile"
if ! bundle check >/dev/null 2>&1; then
  echo
  echo "Downloading the website tools. This happens only once and takes a few minutes."
  bundle install || fail
fi

bundle exec ruby preview/preview.rb
