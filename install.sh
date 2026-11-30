#!/bin/sh
# Moved: the installer now ships with every ClipBridge release. This forwards to it.
set -eu
curl -fsSL https://github.com/HaydenKaufmann/clipbridge/releases/latest/download/install.sh | sh
