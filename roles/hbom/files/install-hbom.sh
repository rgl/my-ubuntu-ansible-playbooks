#!/bin/bash
set -euxo pipefail

# bail when already installed.
if [ -x /usr/local/bin/hbom ]; then
    # e.g. CycloneDX Generator 13.10.1
    actual_version="$(/usr/local/bin/hbom --version | perl -ne '/^CycloneDX Generator (.+)$/ && print $1')"
    if [ "$actual_version" == "$HBOM_VERSION" ]; then
        echo 'ANSIBLE CHANGED NO'
        exit 0
    fi
fi

# download and install.
hbom_url="https://github.com/cdxgen/cdxgen/releases/download/v$HBOM_VERSION/hbom-linux-amd64-slim"
t="$(mktemp -q -d --suffix=.hbom)"
wget -q -O "$t/hbom" "$hbom_url"
install -m 755 "$t/hbom" /usr/local/bin/
rm -rf "$t"
