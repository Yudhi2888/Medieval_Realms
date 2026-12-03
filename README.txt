
name: Build Medieval Realms APK

on:
  workflow_dispatch:
  push:
    branches:
      - main

env:
  GODOT_VERSION: "4.3"

jobs:
  android-build:
    name: Build Android APK
    runs-on: ubuntu-24.04

    container:
      image: barichello/godot-ci:4.3

    steps:
      - name: Download project files
        uses: actions/checkout@v4

      - name: Prepare Godot
        run: |
          mkdir -p ~/.local/share/godot/export_templates/
          mkdir -p ~/.config/
          mv /root/.config/godot ~/.config/godot
          mv /root/.local/share/godot/export_templates/${GODOT_VERSION}.stable ~/.local/share/godot/export_templates/${GODOT_VERSION}.stable

      - name: Configure Android export
        run: |
          cat > export_presets.cfg <<'EOF'
          [preset.0]
          name="Android"
          platform="Android"
          runnable=true
          dedicated_server=false
          custom_features=""
          export_filter="all_resources"
          include_filter=""
          exclude_filter=""
          export_path="build/Medieval_Realms.apk"
          encryption_include_filters=""
          encryption_exclude_filters=""
          encrypt_pck=false
          encrypt_directory=false

          [preset.0.options]
          custom_template/debug=""
          custom_template/release=""
          gradle_build/use_gradle_build=false
          package/unique_name="org.medievalrealms.game"
          package/name="MEDIEVAL REALMS"
          package/signed=true
          version/code=1
          version/name="1.0"
          architectures/armeabi-v7a=false
          architectures/arm64-v8a=true
          EOF

      - name: Import project
        run: |
          godot --headless --editor --path . --quit

      - name: Export Android APK
        run: |
          mkdir -p build
          godot --headless --path . --export-debug "Android" "$PWD/build/Medieval_Realms.apk"

      - name: Save APK
        uses: actions/upload-artifact@v4
        with:
          name: Medieval-Realms-APK
          path: build/Medieval_Realms.apk
          if-no-files-found: error
