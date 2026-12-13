# SPDX-FileCopyrightText: 2026 ReikaDE contributors
# SPDX-License-Identifier: MIT

profile := "release"

default:
    @just --list

build:
    cargo build --profile {{profile}} --locked

test:
    cargo test --locked

lint:
    cargo fmt --all -- --check
    cargo clippy --locked --all-targets -- -D warnings
