#!/bin/bash
# Recreate the data file and seed it, then quit cleanly. Used before taking the
# README screenshots so they show pristine sample data (test_all leaves a
# 更新ログ entry behind).
set -euo pipefail
cd "$(dirname "$0")/.."

FRESH=1 ./dev/run4d.sh Seed_only "$@"
