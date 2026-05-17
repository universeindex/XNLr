# A list of available rules and their signatures can be found here: https://buck2.build/docs/prelude/globals/

load("//Meta/Scripts/CompDb:defs.bzl", "concat_compile_cmds")

concat_compile_cmds(
    name="compile_commands",
    files=[
        "//Kernel:Kernel[full-compilation-database]",
    ],
)

prebuilt_cxx_library(
    name = "limine",

    public_include_directories = ["Vendor/limine/limine-protocol/include"],

    header_only = True,
    visibility = ["PUBLIC"],
)

prebuilt_cxx_library(
    name = "multiboot",

    public_include_directories = ["Vendor/multiboot"],

    header_only = True,
    visibility = ["PUBLIC"],
)
