#!/usr/bin/env bash

# check host system

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

source "${SCRIPT_DIR}/_Msg.sh"

if [[
    "$OSTYPE" != "linux-gnu"* &&
    "$OSTYPE" != "darwin"*
]]; then
    err "unsupported host system '$OSTYPE' (no, you can't build on windows. i know i said i like making my neurons die but like i don't like it THAT much.)"
fi
