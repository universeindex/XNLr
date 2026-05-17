#!/usr/bin/env bash

# setup a compiler toolchain

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

source "${SCRIPT_DIR}/_Msg.sh"
source "${SCRIPT_DIR}/Syscheck.sh"

usage() {
    echo -e "${BOLD_WHITE}SetupToolchain.sh: setup a compiler toolchain."
    echo -e "${RESET}"
    echo -e "${BOLD_YELLOW}Usage: ${RESET}${GREEN} SetupToolchain.sh ${RESET}${YELLOW}<Source>"
    echo -e "${RESET}"
    echo -e "${BOLD_YELLOW}Source:${RESET}"
    echo -e "  ${BOLD_GREEN}bootstrap ${RESET} Download and compile a toolchain (see -bootstrap-gcc/llvm flags)."
    echo -e "  ${BOLD_GREEN}system    ${RESET} Use a system provided toolchain (see -system-* flags)."
    echo -e "${RESET}"
    echo -e "${BOLD_YELLOW}Flags:${RESET}"
    echo -e "  ${BOLD_GREEN}-?              ${RESET} Print this message."
    echo -e "  ${BOLD_GREEN}-bootstrap-gcc  ${RESET} When <Source> is 'bootstrap', build GCC."
    echo -e "  ${BOLD_GREEN}-bootstrap-llvm ${RESET} When <Source> is 'bootstrap', build LLVM."
    echo -e "  ${BOLD_GREEN}-system-cc      ${RESET} When <Source> is 'system', set 'cc' executable path."
    echo -e "  ${BOLD_GREEN}-system-cxx     ${RESET} When <Source> is 'system', set 'cxx' executable path."
    echo -e "  ${BOLD_GREEN}-system-ld      ${RESET} When <Source> is 'system', set 'ld' executable path."
    echo -e "  ${BOLD_GREEN}-system-as      ${RESET} When <Source> is 'system', set 'as' executable path."
    echo -e "  ${BOLD_GREEN}-system-strip   ${RESET} When <Source> is 'system', set 'strip' executable path."
    echo -e "${RESET}"
    exit 0
}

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

# bootstrap, system
SOURCE=""

# gcc, llvm
BOOTSTRAP_TYPE="!"

SYSTEM_CC="!"
SYSTEM_CXX="!"
SYSTEM_LD="!"
SYSTEM_AS="!"
SYSTEM_STRIP="!"

case ${1:-!} in
    "bootstrap")
        SOURCE="bootstrap"
        ;;
    "system")
        SOURCE="system"
        ;;
    "-?")
        usage
        ;;
    "*")
        usage
        err "Invalid toolchain source specified (expected 'bootstrap' or 'system')"
esac

shift

for i in $*; do
    case $i in
        "-?")
            usage
            ;;
        "-bootstrap-gcc")
            if [ "$SOURCE" != "bootstrap" ]; then
                usage
                err "'-bootstrap-gcc' must only be used when <Source> == 'bootstrap'"
            fi
            BOOTSTRAP_TYPE="gcc"
            ;;
        "-bootstrap-llvm")
            if [ "$SOURCE" != "bootstrap" ]; then
                usage
                err "'-bootstrap-llvm' must only be used when <Source> == 'bootstrap'"
            fi
            BOOTSTRAP_TYPE="llvm"
            ;;
        "*")
            usage
            err "unknown flag '$i'"
            ;;
    esac
done

if [ "$SOURCE" = "system" ]; then
    err "system provided toolchain support todo"
fi

if [ "$BOOTSTRAP_TYPE" = "llvm" ]; then
    err "llvm bootstrapping wip"
fi

if [ "$SOURCE" = "bootstrap" ]; then
    if [ "$BOOTSTRAP_TYPE" = "gcc" ]; then
        check_prog "cc"
        check_prog "c++"
        check_prog "make"
        check_prog "bison"
        check_prog "flex"
        check_prog "wget"
        check_prog "tar"

        mkdir -p ${SCRIPT_DIR}/bin

        #info "downloading binutils 2.45.1"
        #wget "https://ftp.gnu.org/gnu/binutils/binutils-2.45.1.tar.xz" -O "${SCRIPT_DIR}/bin/binutils.tar.xz"
        #tar -C "${SCRIPT_DIR}/bin" -xf "${SCRIPT_DIR}/bin/binutils.tar.xz"
        #mv "${SCRIPT_DIR}/bin/binutils-2.45.1" "${SCRIPT_DIR}/bin/binutils-src"
        #mkdir -p "${SCRIPT_DIR}/bin/binutils"

        #info "downloading GCC 15.2.0 source code ..."
        #wget "https://ftp.gnu.org/gnu/gcc/gcc-15.2.0/gcc-15.2.0.tar.xz" -O "${SCRIPT_DIR}/bin/gcc.tar.xz"
        #tar -C "${SCRIPT_DIR}/bin" -xf "${SCRIPT_DIR}/bin/gcc.tar.xz"
        #mv "${SCRIPT_DIR}/bin/gcc-15.2.0" "${SCRIPT_DIR}/bin/gcc-src"
        #mkdir -p "${SCRIPT_DIR}/bin/gcc"

        #info "building binutils 2.45"
        #cd "${SCRIPT_DIR}/bin/binutils-src"
        #mkdir -p build
        #cd build
        #chmod +x ../configure
        #../configure --target=x86_64-elf --prefix="${SCRIPT_DIR}/bin/binutils" --with-sysroot --disable-nls --disable-werror
        #make -j$(nproc)
        #make install -j$(nproc)

        PATH="${PATH}:${SCRIPT_DIR}/bin/binutils/bin"

        #info "building GCC 15.2.0 ..."
        #cd "${SCRIPT_DIR}/bin/gcc-src"
        #mkdir -p build
        #cd build
        #chmod +x ../configure
        #../configure --target=x86_64-elf --prefix="${SCRIPT_DIR}/bin/gcc" --disable-nls --enable-languages=c,c++ --without-headers --disable-hosted-libstdcxx
        #make all-gcc -j$(nproc)
        #make all-target-libgcc -j$(nproc)
        #make all-target-libstdc++-v3 -j$(nproc)
        #make install-gcc -j$(nproc)
        #make install-target-libgcc -j$(nproc)
        #make install-target-libstdc++-v3 -j$(nproc)

        info "setting symlinks ..."
        touch ${SCRIPT_DIR}/bin/cc
        touch ${SCRIPT_DIR}/bin/c++
        touch ${SCRIPT_DIR}/bin/ar
        touch ${SCRIPT_DIR}/bin/nm
        touch ${SCRIPT_DIR}/bin/ranlib
        touch ${SCRIPT_DIR}/bin/gcov
        touch ${SCRIPT_DIR}/bin/gcov-dump
        touch ${SCRIPT_DIR}/bin/gcov-tool
        touch ${SCRIPT_DIR}/bin/lto-dump
        touch ${SCRIPT_DIR}/bin/ld
        touch ${SCRIPT_DIR}/bin/strip
        touch ${SCRIPT_DIR}/bin/objcopy

        rm ${SCRIPT_DIR}/bin/cc
        rm ${SCRIPT_DIR}/bin/c++
        rm ${SCRIPT_DIR}/bin/ar
        rm ${SCRIPT_DIR}/bin/nm
        rm ${SCRIPT_DIR}/bin/ranlib
        rm ${SCRIPT_DIR}/bin/gcov
        rm ${SCRIPT_DIR}/bin/gcov-dump
        rm ${SCRIPT_DIR}/bin/gcov-tool
        rm ${SCRIPT_DIR}/bin/lto-dump
        rm ${SCRIPT_DIR}/bin/ld
        rm ${SCRIPT_DIR}/bin/strip
        rm ${SCRIPT_DIR}/bin/objcopy

        ln -s ${SCRIPT_DIR}/bin/gcc/bin/x86_64-elf-gcc ${SCRIPT_DIR}/bin/cc
        ln -s ${SCRIPT_DIR}/bin/gcc/bin/x86_64-elf-g++ ${SCRIPT_DIR}/bin/c++
        ln -s ${SCRIPT_DIR}/bin/gcc/bin/x86_64-elf-gcc-ar ${SCRIPT_DIR}/bin/ar
        ln -s ${SCRIPT_DIR}/bin/gcc/bin/x86_64-elf-gcc-nm ${SCRIPT_DIR}/bin/nm
        ln -s ${SCRIPT_DIR}/bin/gcc/bin/x86_64-elf-gcc-ranlib ${SCRIPT_DIR}/bin/ranlib
        ln -s ${SCRIPT_DIR}/bin/gcc/bin/x86_64-elf-gcov ${SCRIPT_DIR}/bin/gcov
        ln -s ${SCRIPT_DIR}/bin/gcc/bin/x86_64-elf-gcov-dump ${SCRIPT_DIR}/bin/gcov-dump
        ln -s ${SCRIPT_DIR}/bin/gcc/bin/x86_64-elf-gcov-tool ${SCRIPT_DIR}/bin/gcov-tool
        ln -s ${SCRIPT_DIR}/bin/gcc/bin/x86_64-elf-lto-dump ${SCRIPT_DIR}/bin/lto-dump
        ln -s ${SCRIPT_DIR}/bin/binutils/bin/x86_64-elf-ld ${SCRIPT_DIR}/bin/ld
        ln -s ${SCRIPT_DIR}/bin/binutils/bin/x86_64-elf-ld.bfd ${SCRIPT_DIR}/bin/ld.bfd
        ln -s ${SCRIPT_DIR}/bin/binutils/bin/x86_64-elf-strip ${SCRIPT_DIR}/bin/strip
        ln -s ${SCRIPT_DIR}/bin/binutils/bin/x86_64-elf-objcopy ${SCRIPT_DIR}/bin/objcopy

        info "done!"
    fi
fi
