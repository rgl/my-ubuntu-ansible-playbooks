#!/bin/bash
set -euxo pipefail

# bail when already installed.
if [ -x /opt/microsandbox/msb ]; then
    # e.g. msb 0.8.4
    actual_version="$(/opt/microsandbox/msb --version 2>&1 | perl -ne '/^msb ([^ ]+)/ && print $1')"
    if [ "$actual_version" == "$MICROSANDBOX_VERSION" ]; then
        echo 'ANSIBLE CHANGED NO'
        exit 0
    fi
fi

# download and install.
rm -rf /opt/microsandbox
install -d /opt/microsandbox
wget -qO- "https://github.com/superradcompany/microsandbox/releases/download/v${MICROSANDBOX_VERSION}/microsandbox-linux-x86_64.tar.gz" \
    | tar xz -C /opt/microsandbox --strip-components 0
ln -sf /opt/microsandbox/msb /usr/local/bin/msb
