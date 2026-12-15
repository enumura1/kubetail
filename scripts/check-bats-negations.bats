#!/usr/bin/env bats

setup() {
  script="$BATS_TEST_DIRNAME/check-bats-negations.sh"
  cd "$BATS_TEST_TMPDIR"
  git init -q
}

@test "check-bats-negations reports indented negations in tracked Bats files" {
  printf '\t! true\n' >"bad test.bats"
  git add -- "bad test.bats"

  run sh "$script"
  [ "$status" -eq 1 ]
  [[ "$output" == *"bad test.bats:1:"* ]]
}

@test "check-bats-negations accepts explicit assertions and ignores other files" {
  printf '%s\n' '  run false' '  [ "$status" -eq 1 ]' '  [ ! -e missing ]' >good.bats
  printf '%s\n' '! true' >untracked.bats
  printf '%s\n' '! true' >other.sh
  git add -- good.bats other.sh

  run sh "$script"
  [ "$status" -eq 0 ]
}

@test "check-bats-negations does not hide Git errors" {
  mkdir outside
  cd outside
  GIT_CEILING_DIRECTORIES="$BATS_TEST_TMPDIR" run sh "$script"
  [ "$status" -gt 1 ]
}
