#!/usr/bin/env bash

# Generate a bootable iso

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

source "${SCRIPT_DIR}/_Msg.sh"
source "${SCRIPT_DIR}/Syscheck.sh"

check_prog() {
    if [[ "$#" -ne 1 ]]; then
        printf "${BOLD_RED}check_prog takes 1 argument ($# received)\n"
        exit 70
    fi

    set +e
    command -v $1 > /dev/null
    if [[ $? -ne 0 ]]; then
        err "could not find program '$1'"
    fi
    set -e
}

check_prog "xorriso"
check_prog "mformat"
check_prog "mmd"
check_prog "mcopy"
check_prog "sgdisk"

if [ ! -f "${SCRIPT_DIR}/../Vendor/limine/bin/BOOTX64.EFI" ]; then
    err "could not find Vendor/limine/bin/BOOTX64.EFI. have you ran Meta/FetchDependencies.sh?"
fi

info "generating 'boot.img' ..."

IMG=${SCRIPT_DIR}/../boot.img

touch $IMG
rm $IMG

dd if=/dev/zero bs=1M count=0 seek=8 of=${IMG}

sgdisk $IMG -n 1:2048 -t 1:ef00 -m 1

mformat -i ${IMG}@@1M
mmd -i ${IMG}@@1M ::/EFI ::/EFI/BOOT
mcopy -i ${IMG}@@1M ${SCRIPT_DIR}/../Vendor/limine/bin/BOOTX64.EFI ::/EFI/BOOT
mcopy -i ${IMG}@@1M ${SCRIPT_DIR}/../limine.conf ::/EFI/BOOT
mcopy -i ${IMG}@@1M $(find ${SCRIPT_DIR}/../buck-out -name "draconickrnl.elf") ::/
