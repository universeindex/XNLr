#!/usr/bin/env bash

# Download dependencies.

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

source "${SCRIPT_DIR}/_Msg.sh"
source "${SCRIPT_DIR}/Syscheck.sh"

set +e
command -v wget > /dev/null
if [[ $? -ne 0 ]]; then
    err "could not find program 'wget'"
fi
set -e

mkdir -p Vendor

download_deps() {
    info "downloading limine 12.2.0 ..."
    wget "https://github.com/Limine-Bootloader/Limine/releases/download/v12.2.0/limine-12.2.0.tar.xz" -O "${SCRIPT_DIR}/../Vendor/limine.tar.xz"
    tar -C "${SCRIPT_DIR}/../Vendor" -xf "${SCRIPT_DIR}/../Vendor/limine.tar.xz"
    mv "${SCRIPT_DIR}/../Vendor/limine-12.2.0" "${SCRIPT_DIR}/../Vendor/limine"
    cd "${SCRIPT_DIR}/../Vendor/limine"

    info "building limine 12.2.0 ..."
    ./configure --enable-uefi-x86_64
    make -j$(nproc)

    info "done!"
}

if [ "$(/bin/ls -A ${SCRIPT_DIR}/../Vendor)" ]; then
    info "Vendor/ is not empty. Redownload dependencies?"
    info "(this will rm -rf ${SCRIPT_DIR}/../Vendor/*)"
    read -p "[y/N]: "

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm -rf ${SCRIPT_DIR}/../Vendor/*
        download_deps
        exit 0
    else
        info "ok"
        exit 0
    fi
fi

download_deps
