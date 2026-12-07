#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/lib/test_helpers.sh"

setup
use_real_recommendation "vgv-ai-flutter-plugin"

add_project_file "pubspec.yaml" "name: root_package"
assert_recommended "vgv-ai-flutter-plugin" "Dart package at the root"

add_project_file "app/pubspec.yaml" "name: flutter_app
dependencies:
  flutter:
    sdk: flutter"
assert_recommended "vgv-ai-flutter-plugin" "Flutter app in a subdirectory"

add_project_file "workspace/packages/messages/pubspec.yaml" "name: messages"
assert_recommended "vgv-ai-flutter-plugin" "Dart package in a nested workspace"

add_project_file "workspace/packages/messages/pubspec.yaml.example" "name: example"
assert_silent "no pubspec.yaml in the project"

teardown
finish
