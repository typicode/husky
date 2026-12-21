#!/bin/sh
. test/functions.sh
setup
install

# Information flags must not install hooks or replace an existing hooks path.
git config core.hooksPath custom-hooks
for flag in --help -h
do
  output=$(npx --no-install husky "$flag")
  expect_hooksPath_to_be custom-hooks
  echo "$output" | grep -q 'Usage:'
  test ! -d "./$flag"
done

version=$(node -p "require('./node_modules/husky/package.json').version")
for flag in --version -v
do
  output=$(npx --no-install husky "$flag")
  expect_hooksPath_to_be custom-hooks
  test "$output" = "$version"
  test ! -d "./$flag"
done

# A directory argument, including an unprefixed name, still installs hooks.
npx --no-install husky help
expect_hooksPath_to_be help/_
