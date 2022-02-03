licenses(["notice"])

exports_files(["LICENSE"])

# See the note in __init__.py for why this is needed.
py_library(
    name = "py_init_shim",
    testonly = 1,
    srcs = ["__init__.py"],
    visibility = ["//:__subpackages__"],
)

# Consumed by bazel tests.
filegroup(
    name = "for_bazel_tests",
    testonly = 1,
    srcs = [
        "WORKSPACE",
        "//apple:for_bazel_tests",
        "//tools:for_bazel_tests",
        "@build_bazel_apple_support//:for_bazel_tests",
        "@build_bazel_rules_swift//:for_bazel_tests",
        "@subpar//:subpar.bzl",
        "@xctestrunner//:for_bazel_tests",
    ],
    visibility = ["//:__subpackages__"],
)

platform(
    name = "macos_x86_64",
    constraint_values = [
        "@platforms//cpu:x86_64",
        "@platforms//os:macos",
    ],
)

xcode_version(
    name = "version13_2_1_13C100",
    aliases = [
        "13.2.1",
        "13.2.1.13C100",
    ],
    default_ios_sdk_version = "15.2",
    default_macos_sdk_version = "12.1",
    default_tvos_sdk_version = "15.2",
    default_watchos_sdk_version = "8.3",
    version = "13.2.1.13C100",
)

xcode_config(
    name = "host_xcodes",
    default = ":version13_2_1_13C100",
    versions = [":version13_2_1_13C100"],
)
