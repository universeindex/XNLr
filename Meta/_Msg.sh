#!/usr/bin/env bash

# Logging functions

set -euo pipefail
IFS=$'\n\t'

SCRIPT=$(basename -- "$0")

BLACK="\e[0;30m"
RED="\e[0;31m"
GREEN="\e[0;32m"
YELLOW="\e[0;33m"
BLUE="\e[0;34m"
PURPLE="\e[0;35m"
CYAN="\e[0;36m"
WHITE="\e[0;37m"

BOLD_BLACK="\e[1;30m"
BOLD_RED="\e[1;31m"
BOLD_GREEN="\e[1;32m"
BOLD_YELLOW="\e[1;33m"
BOLD_BLUE="\e[1;34m"
BOLD_PURPLE="\e[1;35m"
BOLD_CYAN="\e[1;36m"
BOLD_WHITE="\e[1;37m"

FAINT="\e[2"

UNDERLINE_BLACK="\e[4;30m"
UNDERLINE_RED="\e[4;31m"
UNDERLINE_GREEN="\e[4;32m"
UNDERLINE_YELLOW="\e[4;33m"
UNDERLINE_BLUE="\e[4;34m"
UNDERLINE_PURPLE="\e[4;35m"
UNDERLINE_CYAN="\e[4;36m"
UNDERLINE_WHITE="\e[4;37m"

RESET="\e[0m"

info() {
    if [[ "$#" -ne 1 ]]; then
        printf "${BOLD_RED}msg.sh: info takes 1 argument ($# received)\n"
        exit 70
    fi

    printf "${BOLD_BLUE}[Meta/${SCRIPT}]: ${RESET}${1}${RESET}\n"
}

err() {
    if [[ "$#" -ne 1 ]]; then
        printf "${BOLD_RED}msg.sh: err takes 1 argument ($# received)\n"
        exit 70
    fi

    printf "${BOLD_RED}[error @ Meta/${SCRIPT}]: ${RESET}${RED}${1}${RESET}\n"
    exit 70
}

warn() {
    if [[ "$#" -ne 1 ]]; then
        printf "${BOLD_RED}msg.sh: err takes 1 argument ($# received)\n"
        exit 70
    fi

    printf "${BOLD_YELLOW}[warning @ Meta/${SCRIPT}]: ${RESET}${1}${RESET}\n"
}
