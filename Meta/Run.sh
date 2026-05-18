#!/usr/bin/env bash

# Run the project

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

BUILD=${SCRIPT_DIR}/Build.sh
BUCK2=${SCRIPT_DIR}/Buck2.sh

source "${SCRIPT_DIR}/_Msg.sh"
source "${SCRIPT_DIR}/Syscheck.sh"

usage() {
    echo -e "${BOLD_WHITE}Run.sh: boot Draconic in QEMU."
    echo -e "${RESET}"
    echo -e "${BOLD_YELLOW}Usage: ${RESET}${GREEN}Run.sh ${RESET}${YELLOW}<Flags>"
    echo -e "${RESET}"
    echo -e "${BOLD_YELLOW}Flags:${RESET}"
    echo -e "  ${BOLD_GREEN}-?                    ${RESET} Print this message."
    echo -e "  ${BOLD_GREEN}-qemu=<path>          ${RESET} Override path to QEMU program. Default is qemu-system-x86_64."
    echo -e "  ${BOLD_GREEN}-mem=<memory>         ${RESET} Set amount of memory; formatted as (int)(K/M/G). Default is 128M."
    echo -e "  ${BOLD_GREEN}-cpus=<count>         ${RESET} Set number of CPU cores. Default is 2."
    echo -e "  ${BOLD_GREEN}-ovmf=<path>          ${RESET} Set the path for the OVMF UEFI firmware. Default is /usr/share/edk2-ovmf/OVMF_CODE.fd. You will likely need to change this."
    echo -e "  ${BOLD_GREEN}-boot=<path>          ${RESET} Optionally override boot disk path. Default is <repository>/boot.img."
    echo -e "  ${BOLD_GREEN}-boot-format=<format> ${RESET} Set format of boot disk. Default is 'raw'."
    echo -e "  ${BOLD_GREEN}-root=<path>          ${RESET} Optionally override root disk path. Default is <repository>/root.qcow2."
    echo -e "  ${BOLD_GREEN}-root-format=<format> ${RESET} Set format of root disk. Default is 'qcow2'."
    echo -e "${RESET}"
}

QEMU="qemu-system-x86_64"
MEM="128M"
CPUS="2"
OVMF="/usr/share/edk2-ovmf/OVMF_CODE.fd"
BOOT="${SCRIPT_DIR}/../boot.img"
BOOT_FORMAT="raw"
ROOT="${SCRIPT_DIR}/../root.qcow2"
ROOT_FORMAT="qcow2"

for i in $*; do
    case $i in
        "")
            ;;
        "-?")
            usage
            exit 0
            ;;
        -qemu=* | "-qemu")
            IFS='=' read -r L R <<< "$i"
            if [ "$R" = "" ]; then
                err "Expected =<path> for flag -qemu"
            fi
            QEMU=$R
            ;;
        -mem=* | "-mem")
            IFS='=' read -r L R <<< "$i"
            if [ "$R" = "" ]; then
                err "Expected =<memory> for flag -mem"
            fi
            MEM=$R
            ;;
        -cpus=* | "-cpus")
            IFS='=' read -r L R <<< "$i"
            if [ "$R" = "" ]; then
                err "Expected =<count> for flag -cpus"
            fi
            CPUS=$R
            ;;
        -ovmf=* | "-ovmf")
            IFS='=' read -r L R <<< "$i"
            if [ "$R" = "" ]; then
                err "Expected =<path> for flag -ovmf"
            fi
            OVMF=$R
            ;;
        -boot=* | "-boot")
            IFS='=' read -r L R <<< "$i"
            if [ "$R" = "" ]; then
                err "Expected =<path> for flag -boot"
            fi
            BOOT=$R
            ;;
        -boot-format=* | "-boot-format")
            IFS='=' read -r L R <<< "$i"
            if [ "$R" = "" ]; then
                err "Expected =<format> for flag -boot-format"
            fi
            BOOT_FORMAT=$R
            ;;
        -root=* | "-root")
            IFS='=' read -r L R <<< "$i"
            if [ "$R" = "" ]; then
                err "Expected =<path> for flag -root"
            fi
            ROOT=$R
            ;;
        -root-format=* | "-root-format")
            IFS='=' read -r L R <<< "$i"
            if [ "$R" = "" ]; then
                err "Expected =<format> for flag -root-format"
            fi
            ROOT_FORMAT=$R
            ;;
        *)
            usage
            err "unknown flag '${i:-}'"
            ;;
    esac
done

if [ ! -e "$BOOT" ]; then
    err "boot disk '$BOOT' does not exist"
fi

set +e
command -v $QEMU > /dev/null
if [[ $? -ne 0 ]]; then
    err "could not find qemu at '$QEMU'"
fi
set -e

if [ ! -e "$OVMF" ]; then
    err "could not find OVMF firmware code at '$OVMF'"
fi

$QEMU -m $MEM -smp $CPUS -drive file=${BOOT},format=${BOOT_FORMAT} -bios $OVMF -d cpu_reset
