#!/bin/sh
# Builds easel and puts it in ~/.easel. Changes nothing else.
set -e
cd "$(dirname "$0")"
PATH="$HOME/.blood/bin:$PATH"
blood build --release easel.main -o ./easel
mkdir -p "$HOME/.easel/bin" "$HOME/.easel/fonts" "$HOME/.easel/guides/built-in"
cp fonts/* "$HOME/.easel/fonts/"
cp guides/*.md "$HOME/.easel/guides/built-in/"
# Copy then rename, so servers already running keep their old binary.
cp easel "$HOME/.easel/bin/easel.new"
mv "$HOME/.easel/bin/easel.new" "$HOME/.easel/bin/easel"
echo "installed $HOME/.easel/bin/easel"
