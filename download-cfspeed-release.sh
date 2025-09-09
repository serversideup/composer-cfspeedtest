#!/bin/bash
set -euo pipefail
SCRIPT_DIR=$(dirname $(readlink -f $0))
CFSPEEDTEST_VERSION="1.4.1"
CFSPEEDTEST_ARCH=("aarch64-apple-darwin" "aarch64-unknown-linux-gnu" "x86_64-unknown-linux-gnu")
DEST_DIR="${SCRIPT_DIR}/bin" 

TMP_DIR=$(mktemp -d)
mkdir -p "$TMP_DIR"
trap "rm -rf $TMP_DIR" EXIT

for arch in "${CFSPEEDTEST_ARCH[@]}"; do
    curl -L "https://github.com/code-inflation/cfspeedtest/releases/download/v${CFSPEEDTEST_VERSION}/cfspeedtest-${arch}.tar.gz" | tar -xz -C "$TMP_DIR"
    mv "$TMP_DIR/cfspeedtest" "$DEST_DIR/cfspeedtest_${arch}"
    chmod +x "$DEST_DIR/cfspeedtest_${arch}"
done

rm -rf "$TMP_DIR"