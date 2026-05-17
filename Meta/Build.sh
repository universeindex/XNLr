#!/usr/bin/env bash

# Build the project

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

BUCK2="${SCRIPT_DIR}/Buck2.sh"

source "${SCRIPT_DIR}/_Msg.sh"
source "${SCRIPT_DIR}/Syscheck.sh"

# dbg, rel
BUILD_PROFILE="dbg"

GENISO=false

usage() {
    echo -e "${BOLD_WHITE}Build.sh: builds the project."
    echo -e "${RESET}"
    echo -e "${BOLD_YELLOW}Usage: ${RESET}${GREEN}Build.sh ${RESET}${YELLOW}<Profile> <Flags>"
    echo -e "${RESET}"
    echo -e "${BOLD_YELLOW}Profile:${RESET}"
    echo -e "  ${BOLD_GREEN}dbg     ${RESET} (DEFAULT) Keep debug symbols and disable optimization"
    echo -e "  ${BOLD_GREEN}dbg-opt ${RESET} Keep debug symbols but apply release optimization"
    echo -e "  ${BOLD_GREEN}rel     ${RESET} Strip binaries and optimize with -O2 (among others)"
    echo -e "${RESET}"
    echo -e "${BOLD_YELLOW}Flags:${RESET}"
    echo -e "  ${BOLD_GREEN}-?       ${RESET} Print this message."
    echo -e "  ${BOLD_GREEN}-geniso ${RESET} Run Meta/GenISO.sh after building."
    echo -e "  ${BOLD_GREEN}-comp-db ${RESET} Generate a compilation database for clangd or other LSPs and exit"
    echo -e "${RESET}"
    echo -e "${BOLD_WHITE}To run the built binary, use Run.sh."
    echo -e "${RESET}"
    exit 0
}

case ${1:-!} in
    "dbg" | "!")
        BUILD_PROFILE="dbg"
        ;;
    "dbg-opt")
        BUILD_PROFILE="dbg-opt"
        ;;
    "rel")
        BUILD_PROFILE="rel"
        ;;
    "-?" | "*")
        usage
        ;;
esac

shift

for i in $*; do
    case $i in
        "-?")
            usage
            ;;
        "-geniso")
            GENISO=true
            ;;
        "-comp-db")
            info "generating compilation database ..."
            $BUCK2 build //:compile_commands
            exit 0
            ;;
        *)
            err "Unknown flag '$i'. Use '-?' to see available options."
            exit 1
            ;;
    esac
done

if [ ! -d ${SCRIPT_DIR}/../buck-out ]; then
    $BUCK2 clean
fi

info "building kernel ..."
$BUCK2 build //Kernel:Kernel \
    -c build.profile=$BUILD_PROFILE \

if $GENISO; then
    ${SCRIPT_DIR}/GenISO.sh
fi

info "build finished!"
