#!/bin/sh
# Builds easel for 64-bit ARM Linux on this Mac and installs it in ~/.easel on an SSH host.
set -e
cd "$(dirname "$0")"
host="${1:?usage: ./install-pi.sh HOST}"
PATH="$HOME/.blood/bin:$PATH"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
# generic: the default needs a pi 5 or newer
BLOOD_CC="$PWD/tools/zig-link" BLOOD_CPU=generic \
  blood build --release easel.main --target aarch64-unknown-linux-gnu -o "$out/easel"
ssh "$host" 'mkdir -p ~/.easel/bin ~/.easel/fonts ~/.easel/guides/built-in'
scp -q fonts/* "$host:.easel/fonts/"
scp -q guides/*.md "$host:.easel/guides/built-in/"
scp -q "$out/easel" "$host:.easel/bin/easel.new"
ssh "$host" 'mv ~/.easel/bin/easel.new ~/.easel/bin/easel && ~/.easel/bin/easel version'
