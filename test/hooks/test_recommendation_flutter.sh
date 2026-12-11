#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/lib/test_helpers.sh"

setup
use_real_recommendation "vgv-ai-flutter-plugin"

add_project_file "pubspec.yaml" "name: root_package"
assert_recommended "vgv-ai-flutter-plugin" "Dart package at the root"

add_project_file "docs/plan/app.md" "Build a Flutter app"
assert_recommended "vgv-ai-flutter-plugin" "Flutter plan outside Git"

add_project_file "app/pubspec.yaml" "name: nested_package"
assert_silent "nested package outside Git is skipped"

git -C "$TEST_DIR" init -q
add_project_file "app/pubspec.yaml" "name: flutter_app
dependencies:
  flutter:
    sdk: flutter"
assert_recommended "vgv-ai-flutter-plugin" "Flutter app in a subdirectory"

git -C "$TEST_DIR" init -q
add_project_file "workspace/packages/messages/pubspec.yaml" "name: messages"
assert_recommended "vgv-ai-flutter-plugin" "Dart package in a nested workspace"

git -C "$TEST_DIR" init -q
add_project_file "workspace/packages/messages/pubspec.yaml.example" "name: example"
assert_silent "no pubspec.yaml in the project"

git -C "$TEST_DIR" init -q
add_project_file ".gitignore" "/build/"
add_project_file "build/generated/pubspec.yaml" "name: generated"
assert_silent "Git-ignored build output is skipped"

git -C "$TEST_DIR" init -q
add_project_file "app/node_modules/example/pubspec.yaml" "name: tracked_package"
git -C "$TEST_DIR" add -- app/node_modules/example/pubspec.yaml
assert_recommended "vgv-ai-flutter-plugin" "tracked package in a directory named node_modules"

git -C "$TEST_DIR" init -q
add_project_file "packages/build/pubspec.yaml" "name: build"
git -C "$TEST_DIR" add -- packages/build/pubspec.yaml
assert_recommended "vgv-ai-flutter-plugin" "tracked Dart package with a build directory name"

git -C "$TEST_DIR" init -q
add_project_file "apps/new app/pubspec.yaml" "name: new_app"
assert_recommended "vgv-ai-flutter-plugin" "new untracked Dart package"

teardown
finish
