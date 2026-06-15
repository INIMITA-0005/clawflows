#!/usr/bin/env bats
# Integrity checks for the real community workflows shipped in the repo.
# These scan the actual workflows/available/community/ directory (not the
# isolated test environment) to guard against malformed frontmatter.

load '../test_helper'

# Real community workflow directory (repo, not the temp test env).
COMMUNITY_REAL="${TESTS_DIR}/../workflows/available/community"
README_REAL="${TESTS_DIR}/../README.md"

# get the first value of a frontmatter field from a WORKFLOW.md
_field() {
    local file="$1" key="$2"
    grep -m1 "^${key}:" "$file" 2>/dev/null | sed "s/^${key}:[[:space:]]*//"
}

@test "community: every workflow folder name matches its frontmatter name" {
    local bad=0
    for dir in "$COMMUNITY_REAL"/*/; do
        local name file fm_name
        name="$(basename "$dir")"
        file="${dir}WORKFLOW.md"
        [ -f "$file" ] || { echo "missing WORKFLOW.md: $name"; bad=1; continue; }
        fm_name="$(_field "$file" name)"
        if [ "$fm_name" != "$name" ]; then
            echo "name mismatch: folder=$name frontmatter=$fm_name"
            bad=1
        fi
    done
    [ "$bad" -eq 0 ]
}

@test "community: every workflow has a non-empty description" {
    local bad=0
    for dir in "$COMMUNITY_REAL"/*/; do
        local name file fm_desc
        name="$(basename "$dir")"
        file="${dir}WORKFLOW.md"
        fm_desc="$(_field "$file" description)"
        if [ -z "$fm_desc" ]; then
            echo "no description: $name"
            bad=1
        fi
    done
    [ "$bad" -eq 0 ]
}

@test "build-meal-pick: exists with expected frontmatter" {
    local file="${COMMUNITY_REAL}/build-meal-pick/WORKFLOW.md"
    [ -f "$file" ]
    [ "$(_field "$file" name)" = "build-meal-pick" ]
    [ "$(_field "$file" emoji)" = "🍜" ]
    [ "$(_field "$file" author)" = "@davehappyminion" ]
    # schedule is quoted in frontmatter
    run _field "$file" schedule
    assert_output --partial "11am, 5pm"
    run cat "$file"
    assert_output --partial "decision fatigue"
}

@test "build-meal-pick: is listed in the README community table" {
    run grep -F "build-meal-pick" "$README_REAL"
    assert_success
    assert_output --partial "workflows/available/community/build-meal-pick/WORKFLOW.md"
}
