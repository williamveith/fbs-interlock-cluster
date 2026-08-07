#!/usr/bin/env bash

set -eu

curl \
    --fail \
    --silent \
    --show-error \
    --max-time 2 \
    http://127.0.0.1:18090/healthz \
    >/dev/null