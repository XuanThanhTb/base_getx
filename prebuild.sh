#!/bin/bash
echo Pre-build ...

# shellcheck disable=SC2103
flutter pub clean

flutter pub get

dart run build_runner build --delete-conflicting-outputs

echo \[Completed\] pre-build!!!
