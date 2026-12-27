---
type: architecture
title: Architecture Overview
description: SplitLocal is an offline-first Flutter application organized by feature, with Riverpod providers and services between the UI and Hive persistence. Startup opens the local database before the app chooses onboarding or the main home screen.
tags: [architecture, flutter, riverpod, hive, startup]
verified:
  - by: openwiki/0.11.0
    at: 2026-12-27T06:38:53.572Z
sources:
  - id: openwiki-source-362e06c30ccfdafd87339cb0
    resource: repo://ARCHITECTURE.md
  - id: openwiki-source-fdbe785af1725ce48011f1a2
    resource: repo://lib/app.dart
  - id: openwiki-source-211163f3b99eb23fa846de0c
    resource: repo://lib/features/expenses/providers/transactions_provider.dart
  - id: openwiki-source-38685d889fabdc1805b6e791
    resource: repo://lib/features/groups/providers/groups_provider.dart
  - id: openwiki-source-d1d82248fd190cf516d65121
    resource: repo://lib/main.dart
  - id: openwiki-source-b33debcdc61f155a4d6d00ae
    resource: repo://lib/shared/providers/services_provider.dart
generated: { by: "codex", at: "2026-12-27T06:38:53.572Z" }
---

# Architecture Overview

## Layering

SplitLocal follows a feature-first flow: Flutter screens and widgets present
state, Riverpod providers coordinate feature behavior, reusable services contain
cross-feature logic, and `LocalStorageService` is the boundary around Hive.
Models live with their features and expose JSON serialization for backup and
restore. The intended dependency direction is UI → providers/services → local
storage, so screens do not access Hive directly.

## State ownership

Riverpod code generation provides both service providers and feature state. The
shared service provider constructs storage, debt calculation, contacts,
WhatsApp, and export/import services; dependent services receive their
dependencies through `ref.watch`. Feature notifier providers own CRUD state,
call the storage service, and invalidate themselves after writes. Family
providers derive group-specific transactions and balances from the shared
transaction state.

This creates a reactive chain for local changes: a provider writes through the
storage boundary, invalidates its state, derived providers recompute, and
widgets observing those providers rebuild.

## Runtime entrypoints

`main` ensures Flutter bindings, initializes Hive, registers all adapters, opens
the six local boxes, and starts `SplitLocalApp` inside a `ProviderScope`.
`SplitLocalApp` watches initialization and theme providers. It shows a loading
scaffold while initialization is pending, routes to onboarding when the local
completion marker is false, and routes to `HomeScreen` after onboarding is
complete. Initialization failures are rendered as an error scaffold.

## Persistence and domain boundaries

Hive is local-only storage for users, groups, transactions, settings, and friend
indexes. The storage service exposes typed CRUD operations and backup methods;
feature providers consume it rather than coupling screens to Hive. The domain
model page describes the persisted entities and their currency-aware fields.

## Architectural consequences

- The app works without a server or authentication because the runtime data path
  is local Hive storage.
- Provider invalidation is the refresh mechanism after mutations; callers should
  preserve that pattern when adding new CRUD operations.
- Startup ordering matters: adapters and boxes must exist before providers read
  them.
- New cross-cutting integrations belong in services and Riverpod providers,
  while feature-specific screens should remain presentation-focused.

## Evidence

- Layering and Riverpod organization: `repo://ARCHITECTURE.md#L6-L71`
- Generated service providers and dependency wiring: `repo://lib/shared/providers/services_provider.dart#L10-L35`
- CRUD provider invalidation: `repo://lib/features/groups/providers/groups_provider.dart#L7-L31`, `repo://lib/features/expenses/providers/transactions_provider.dart#L9-L33`
- Derived family providers for group transactions and balances: `repo://lib/features/expenses/providers/transactions_provider.dart#L36-L88`
- Startup registration/opening and ProviderScope: `repo://lib/main.dart#L12-L36`
- Onboarding/home routing and loading/error states: `repo://lib/app.dart#L9-L40`
