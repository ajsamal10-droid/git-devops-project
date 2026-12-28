#!/usr/bin/env bash
# Simple health check: prints OK if the URL responds with HTTP 200.
URL="${1:-https://github.com}"
CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")
if [ "$CODE" = "200" ]; then echo "OK: $URL ($CODE)"; else echo "FAIL: $URL ($CODE)"; exit 1; fi
