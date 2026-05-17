# X Is Not Linux **reborn** (XNLr)

An operating system.

More specifically, an amalgamation of various ideas and concepts from other operating systems.

## why?

I enjoy making my neurons die. I think writing an operating system is a very effective way to do that.

also the name is a joke referencing XNU which stands for X Is Not Unix. this is reborn because i tried to write an OS around a year ago also named XNL but I had absolutely zero fucking clue what i was doing lmao

## building

1. Setup toolchain: `Meta/SetupToolchain.sh bootstrap -bootstrap-gcc`
2. Build: `Meta/Build.sh dbg/dbg-opt/rel`
3. Create boot disk: `Meta/GenISO.sh`
4. Run: `Meta/Run.sh`

This expects you to have QEMU installed to run the build. You can pass `-?` to any script to see its options and flags.

Currently this only supports building with GCC, but later will support using a system provided compiler and either GCC or Clang.
