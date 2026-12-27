---
type: quickstart
title: SplitLocal Quickstart
description: SplitLocal is a local-only, offline-first Flutter expense-sharing app. This entry point covers setup, the runtime path, and links contributors to the architecture, workflow, testing, and build pages.
tags: [quickstart, flutter, offline-first, expenses]
verified:
  - by: openwiki/0.11.0
    at: 2026-12-27T06:38:53.572Z
sources:
  - id: openwiki-source-362e06c30ccfdafd87339cb0
    resource: repo://ARCHITECTURE.md
  - id: openwiki-source-ecb380396ac4c828c118f713
    resource: repo://GETTING_STARTED.md
  - id: openwiki-source-fdbe785af1725ce48011f1a2
    resource: repo://lib/app.dart
  - id: openwiki-source-d1d82248fd190cf516d65121
    resource: repo://lib/main.dart
  - id: openwiki-source-23775c3de52f3ab95a13cb8b
    resource: repo://README.md
generated: { by: "codex", at: "2026-12-27T06:38:53.572Z" }
---

# SplitLocal Quickstart

## What the app is

SplitLocal manages group and one-to-one expenses entirely on the device. It
uses Flutter for presentation, Riverpod for state and dependency wiring, and
Hive CE for local persistence. Core workflows are onboarding, group creation,
expense splitting, balance review, settlement, backup/restore, and optional
WhatsApp sharing.

## First run

From the repository root:

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

The Task runner provides equivalent shortcuts: `task install` for setup and
`task run` to launch the app. The first runtime initializes Hive, registers
adapters, opens local boxes, and then shows onboarding or the home screen based
on the local onboarding marker.

## Core development loop

1. Add or edit feature code under `lib/features`, shared behavior under
   `lib/shared`, or cross-feature services under `lib/services`.
2. Regenerate Riverpod, Hive, and JSON code after annotated source changes.
3. Run `dart format .`, `flutter analyze`, and `flutter test`.
4. Use focused service/provider/widget tests while iterating, then run the full
   suite before handoff.

## Navigation map

- Architecture and state ownership: [Architecture Overview](architecture/overview.md)
- Persisted entities and storage: [Domain Models and Persistence](architecture/data-models.md)
- Adding an expense: [Expense Creation and Splitting](workflows/expense-lifecycle.md)
- Balances and payments: [Balances and Settlement](workflows/balances-and-settlement.md)
- Backup/restore: [Backup and Restore](workflows/backup-restore.md)
- Contacts and WhatsApp: [Contacts and Sharing Integrations](integrations/device-sharing.md)
- Build and CI commands: [Build, Code Generation, and Validation](operations/build-and-test.md)
- Test coverage map: [Testing Strategy](testing/strategy.md)

## Evidence

- Project purpose and manual quick start: `repo://README.md#L1-L20`
- Setup, generation, and run commands: `repo://GETTING_STARTED.md#L38-L51`
- Task setup and run commands: `repo://GETTING_STARTED.md#L3-L34`
- Runtime initialization and app routing: `repo://lib/main.dart#L12-L36`, `repo://lib/app.dart#L9-L40`
