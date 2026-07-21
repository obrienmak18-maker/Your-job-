#!/usr/bin/env bash
# CI bootstrap script — generates platform folders when Flutter is available.
set -euo pipefail

PLATFORMS="${1:-android,ios,web,windows,macos}"

echo "Generating Flutter platform files for: $PLATFORMS"
flutter create . \
  --org com.yourjob \
  --project-name your_job \
  --platforms="$PLATFORMS"

echo "Installing dependencies..."
flutter pub get

echo "Running analyzer..."
flutter analyze --fatal-infos

echo "Running tests..."
flutter test

echo "CI bootstrap complete."
