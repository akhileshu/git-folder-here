#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCRIPT_PATH="$ROOT_DIR/git-folder-here"
URL="https://github.com/akhileshu/boilerplates-and-snippets/tree/main/next-express/src"

fail() {
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

run_case() {
    local shell_name=$1
    local tmp_dir
    tmp_dir="$(mktemp -d)"
    trap 'rm -rf "$tmp_dir"' RETURN

    (
        cd "$tmp_dir"
        "$shell_name" "$SCRIPT_PATH" "$URL"
    ) || fail "$shell_name could not clone the folder"

    [[ -d "$tmp_dir/src" ]] || fail "$shell_name did not create ./src"
    find "$tmp_dir/src" -mindepth 1 -print -quit >/dev/null || fail "$shell_name created an empty ./src"

    trap - RETURN
    rm -rf "$tmp_dir"
}

[[ -x "$(command -v git)" ]] || fail "git is required"
[[ -x "$(command -v bash)" ]] || fail "bash is required"
[[ -x "$(command -v zsh)" ]] || fail "zsh is required"

run_case bash
run_case zsh

printf 'PASS: bash and zsh cloned %s\n' "$URL"
