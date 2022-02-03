#!/bin/bash
bazel clean
bazel --nohome_rc --nosystem_rc build \
    --xcode_version_config=//:host_xcodes \
    --incompatible_strict_action_env \
    --extra_execution_platforms=//:macos_x86_64 \
    --cpu=ios_x86_64 \
    --@build_bazel_rules_swift//swift:universal_tools \
    --execution_log_json_file=log.json \
    examples/ios/HelloWorldSwift
mv log.json "$(uname -m).log"
