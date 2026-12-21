default:
    @just --list

check: core api cli hygiene

core:
    scripts/ci/core.sh

api:
    scripts/ci/api.sh

cli:
    scripts/ci/cli.sh

hygiene:
    scripts/ci/deny.sh
    scripts/ci/machete.sh
    typos

fmt:
    cargo fmt --all

test:
    cargo test --workspace
