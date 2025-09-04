#!/usr/bin/env bats

@test "one arg" {
  result="$(./urlencode 'hello?')"
  [ "$result" = "hello%3F" ]
}

@test "two args" {
  result="$(./urlencode hello 'world?')"
  [ "$result" = "hello%20world%3F" ]
}

@test "no args" {
  result="$(echo 'hello world?' | ./urlencode)"
  [ "$result" = "hello%20world%3F" ]
}

@test "no args, two lines" {
  result="$((echo 'hello world?'; echo 'no, goodbye') | ./urlencode)"
  [ "$result" = $'hello%20world%3F\nno%2C%20goodbye' ]
}
