
name: Build Medieval Realms APK

on:
  workflow_dispatch:
  push:
    branches:
      - main

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout project
        uses: actions/checkout@v4

      - name: Build Android APK
        shell: bash
        run: |
          mkdir -p build
          docker run --rm \
            -v "$PWD:/project" \
            -w /project \
            barichello/godot-ci:4.3 \
            godot --headless --path /project \
            --export-debug "Android" /project/build/Medieval_Realms.apk

      - name: Upload APK
        uses: actions/upload-artifact@v4
        with:
          name: Medieval-Realms-APK
          path: build/Medieval_Realms.apk
          if-no-files-found: error
