#!/bin/sh
# Decode base64-committed images into real binaries at build time (same pattern as the ANTS site).
set -e
for f in img/*.b64; do [ -e "$f" ] || continue; base64 -d "$f" > "${f%.b64}"; done
