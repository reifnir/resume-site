#!/bin/bash
set -e

# dotnet pre-reqs
apk add bash icu-libs krb5-libs libgcc libintl libssl1.1 libstdc++ zlib

# install dotnet
SCRIPT_PATH="/tmp/dotnet-install.sh"
curl -sLo "$SCRIPT_PATH" "https://dot.net/v1/dotnet-install.sh"
chmod +x "$SCRIPT_PATH"
"$SCRIPT_PATH" -c 3.1
