# X Is Not Linux **reborn** (XNLr)

An operating system.

More specifically, an amalgamation of various ideas and concepts from other operating systems.

## why?

I enjoy making my neurons die. I think writing an operating system is a very effective way to do that.

also the name is a joke referencing XNU which stands for X Is Not Unix. this is reborn because i tried to write an OS around a year ago also named XNL but I had absolutely zero fucking clue what i was doing lmao

## building

1. Setup toolchain: `Meta/SetupToolchain.sh <bootstrap/system> <-bootstrap-gcc/llvm / -system-*>`
2. Build: `Meta/Build.sh all`
3. Run: `Meta/Run.sh`

You can specify which components to build. `all` builds everything. Additionally, pass `-?` to any script to see usage info.

You can launch QEMU with `Meta/Run.sh`.
