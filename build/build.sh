#!/usr/bin/env bash

set -e

build_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_dir="$build_dir/target"
mkdir -p "$target_dir"

xcodebuild -project "$build_dir/../src/Tomighty.xcodeproj" \
    -target Tomighty -configuration Release -arch "$(uname -m)" \
    CODE_SIGN_IDENTITY=- \
    CODE_SIGN_INJECT_BASE_ENTITLEMENTS=NO \
    SYMROOT="$target_dir" \
    CONFIGURATION_BUILD_DIR="$target_dir" \
    OBJROOT="$target_dir/intermediates" \
    "$@" build
