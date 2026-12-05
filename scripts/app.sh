#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
if [ "$(uname -s)" != Darwin ]; then
	echo "scripts/app.sh builds the macOS app; on other systems use go run ." >&2
	exit 1
fi
bin=$(mktemp -d)
trap 'rm -rf "$bin"' EXIT
go build -o "$bin/cterm" .
go run github.com/nullentropy/caution/cmd/appbundle -bin "$bin/cterm" -name "cterm" \
	-id dev.caution.cterm -icon icon.png -o dist/
codesign --force -s - "dist/cterm.app"
echo "dist/cterm.app"
