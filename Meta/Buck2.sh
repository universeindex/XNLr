#!/usr/bin/env bash

# This is a script to check if buck2 is on the system, and download it if it is not

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

source "${SCRIPT_DIR}/_Msg.sh"
source "${SCRIPT_DIR}/Syscheck.sh"

download_buck2() {
    set +e
    command -v wget
    if [[ $? -ne 0 ]]; then
        err "could not find program 'wget'"
    fi

    command -v zstd
    if [[ $? -ne 0 ]]; then
        err "could not find program 'zstd'"
    fi
    set -e

    # Release 2026-05-01
    local AARCH64_DARWIN="https://github.com/facebook/buck2/releases/download/2026-05-01/buck2-aarch64-apple-darwin.zst"
    local AARCH64_LINUX="https://github.com/facebook/buck2/releases/download/2026-05-01/buck2-aarch64-unknown-linux-gnu.zst"
    local X86_64_DARWIN="https://github.com/facebook/buck2/releases/download/2026-05-01/buck2-x86_64-apple-darwin.zst"
    local X86_64_LINUX="https://github.com/facebook/buck2/releases/download/2026-05-01/buck2-x86_64-unknown-linux-gnu.zst"

    local URL=""

    echo $(uname -m)

    case $(uname -m) in
        "arm64"*)
            case $OSTYPE in
                linux-gnu)
                    URL=$AARCH64_LINUX
                    ;;
                darwin)
                    URL=$AARCH64_DARWIN
                    ;;
            esac
            ;;
        "x86_64"*)
            case $OSTYPE in
                linux-gnu)
                    URL=$X86_64_LINUX
                    ;;
                darwin)
                    URL=$X86_64_DARWIN
                    ;;
            esac
            ;;
    esac

    info "downloading ${UNDERLINE_WHITE}'${URL}'${RESET} ..."
    mkdir -p "${SCRIPT_DIR}/bin"
    wget $URL -O "${SCRIPT_DIR}/bin/buck2.zst"
    zstd -d "${SCRIPT_DIR}/bin/buck2.zst"
    rm "${SCRIPT_DIR}/bin/buck2.zst"

    chmod +x "${SCRIPT_DIR}/bin/buck2"

    info "buck2 downloaded!"
}

BUCK2="${SCRIPT_DIR}/bin/buck2"

set +e
BUCK2_EXISTS=true
command -v buck2
if [[ ${?} != 0 && !(-e $BUCK2) ]]; then
    BUCK2_EXISTS=false
else
    BUCK2="buck2"
fi
set -e

if ! $BUCK2_EXISTS; then
    info "buck2 was not found on your system. download it now?"
    info "note: this will save the buck2 program within this repository; it will not be installed system-wide"
    read -p "[y/N]: "

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        download_buck2
    else
        info "ok"
    fi
fi

$BUCK2 $@
