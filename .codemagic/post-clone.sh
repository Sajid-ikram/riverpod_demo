#!/bin/bash

PODFILE_PATH="ios/Podfile"

if grep -q "target 'Runner' do" "$PODFILE_PATH"; then
  echo "Updating Podfile to use_frameworks!"
  sed -i '' "/target 'Runner' do/a\\
  \ \ use_frameworks!
  " "$PODFILE_PATH"
else
  echo "Runner target not found in Podfile."
  exit 1
fi
