---
type: operations
title: Build, Code Generation, and Validation
description: SplitLocal uses Flutter and generated Dart code for Riverpod, Hive, and JSON models. This page records the setup, validation, CI, and release-build commands that keep the generated application consistent.
tags: [flutter, build, code-generation, ci, validation]
verified:
  - by: openwiki/0.11.0
    at: 2026-12-27T06:38:53.572Z
sources:
  - id: openwiki-source-164e2da859b5277df81c7d94
    resource: repo://.github/workflows/ci.yml
  - id: openwiki-source-3a940e90373c9f4e2049d57d
    resource: repo://analysis_options.yaml
  - id: openwiki-source-ecb380396ac4c828c118f713
    resource: repo://GETTING_STARTED.md
  - id: openwiki-source-1340152d47c0876023f1fd2b
    resource: repo://TASK_COMMANDS.md
generated: { by: "codex", at: "2026-12-27T06:38:53.572Z" }
---

# Build, Code Generation, and Validation

## Setup and generated code

Install dependencies with `flutter pub get`. Before the first run, and after
changing annotated models or providers, regenerate code with:

```bash
dart run build_runner build --delete-conflicting-outputs
```

The generated files include Riverpod provider implementations, Hive adapters,
and JSON serialization. A watch mode is documented for development:
`flutter pub run build_runner watch --delete-conflicting-outputs`.

The repository also offers Task aliases. `task install` performs first-time
setup, `task generate-code` runs generators, and `task run` launches the app.

## Local validation

The normal checks are:

```bash
dart format .
flutter analyze
flutter test
```

Use `flutter test <path>` for a focused test and `flutter test --coverage` for
a coverage report. `task lint` and `task ci` combine the documented formatting,
analysis, and test checks.

The analyzer includes `flutter_lints`, requires several const/formatting/style
rules, excludes generated and platform directories, and treats generated files
as outside normal source analysis.

## CI contract

The GitHub workflow runs on macOS for pushes and pull requests to main/master.
It installs stable Flutter, fetches dependencies, runs build_runner, checks
formatting with `dart format --set-exit-if-changed`, analyzes with non-fatal
info diagnostics, and runs the test suite. iOS pods are installed as a final
best-effort step.

## Release builds

Task targets exist for Android APKs, Android App Bundles, iOS, and all
platforms. The corresponding manual commands are `flutter build apk --release`,
`flutter build appbundle --release`, and `flutter build ios --release` (iOS
requires macOS tooling). `task clean-generate` or the documented Flutter clean
and build_runner cleanup sequence is the recovery path for stale generated
outputs.

## Evidence

- Manual setup, generation, tests, analysis, and release commands: `repo://GETTING_STARTED.md#L38-L51`, `repo://GETTING_STARTED.md#L75-L147`
- Task command surface: `repo://TASK_COMMANDS.md#L24-L35`, `repo://TASK_COMMANDS.md#L77-L113`
- CI sequence and flags: `repo://.github/workflows/ci.yml#L9-L46`
- Lint baseline and analyzer exclusions: `repo://analysis_options.yaml#L1-L25`
- Package generators and test dependencies: `repo://pubspec.yaml#L1-L48`
