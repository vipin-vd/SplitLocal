---
type: domain-models
title: Domain Models and Persistence
description: SplitLocal models users, groups, and transactions as Hive-persisted, JSON-serializable entities. This page explains the identifiers, relationships, currency fields, and storage invariants that support expense sharing.
tags: [domain, persistence, hive, json, currency]
verified:
  - by: openwiki/0.11.0
    at: 2026-12-27T06:38:53.572Z
sources:
  - id: openwiki-source-0576a4c415cbbc1ec325cdb1
    resource: repo://lib/features/expenses/models/transaction.dart
  - id: openwiki-source-84aef328272e394ee4fc6654
    resource: repo://lib/features/groups/models/group.dart
  - id: openwiki-source-ddeee332de61594d37ede34e
    resource: repo://lib/features/groups/models/user.dart
  - id: openwiki-source-d1d82248fd190cf516d65121
    resource: repo://lib/main.dart
  - id: openwiki-source-67a95ff0ca6c6f9de974ca14
    resource: repo://lib/services/storage/local_storage_service.dart
generated: { by: "codex", at: "2026-12-27T06:38:53.572Z" }
---

# Domain Models and Persistence

## Entity model

`User` is the identity used throughout the app. Each user has a stable string
identifier, display name, optional phone number, creation timestamp, and an
`isDeviceOwner` flag. The device owner is the local administrator used by
onboarding and balance flows; users are serialized through generated JSON
methods and persisted with Hive type ID `0`.

`Group` is the container for shared expenses. It stores member user IDs, the
user who created it, timestamps, a currency code (defaulting to `INR`), and an
`isFriendGroup` flag. Friend groups represent the hidden one-to-one grouping
used by individual friend expenses. Groups use Hive type ID `1`.

`Transaction` is the single record type for both expenses and payments. It
references a group, transaction type, description, total amount, timestamp,
creator, category, optional notes/receipt, recurring metadata, and an optional
transaction-level currency. Its `payers` map records user IDs to amounts paid;
its `splits` map records user IDs to amounts owed. The same shape therefore
supports multiple payers for an expense and the payer/recipient relationship
needed for a payment. Transactions use Hive type ID `4`.

The transaction also carries a `SplitMode` and `ExpenseCategory`. Enumerated
domain values have dedicated Hive adapters, keeping persisted values compatible
with the generated model code.

## Storage boundary

`LocalStorageService` is the application-facing persistence boundary. It gets
typed Hive boxes for users, groups, transactions, settings, friends, and hidden
friends; callers use service methods such as `saveUser`, `saveGroup`,
`saveTransaction`, and the corresponding read/delete methods rather than
accessing boxes directly. Group deletion also removes all transactions whose
`groupId` matches the deleted group, preventing orphaned expense records.

Transactions returned for a group are sorted newest-first by timestamp. Settings
are stored in a dynamic box, including the `onboarding_complete` marker. Friend
and hidden-friend boxes store user IDs as strings.

## Serialization and backup invariants

The three primary entities use `json_serializable` factories and `toJson`
methods. `exportToJson` emits a version, export timestamp, and arrays of users,
groups, and transactions. `importFromJson` requires all three arrays; in replace
mode it clears those three boxes before deserializing and saving each entity, and
in merge mode it preserves existing records. This means a backup is a complete
snapshot of the core domain data, while settings and friend-ID indexes are not
included in the exported payload.

## Startup and schema registration

Before the UI starts, `main` initializes Hive, registers the adapters for user,
group, transaction type, split mode, transaction, and expense category, and
opens the six boxes used by the storage service. The adapter type IDs are part
of the persisted schema and must remain unique and stable when models evolve.

## Currency ownership

Groups have a configured currency, while transactions may override it with a
transaction-level currency. Consumers must keep amounts currency-aware rather
than combining values from different currencies. The `isFriendGroup` marker is a
domain distinction that affects how friend expenses choose their currency; it
does not change the transaction storage shape.

## Evidence

- `User` fields, Hive type ID, and JSON methods: `repo://lib/features/groups/models/user.dart#L6-L33`
- `Group` membership, currency, friend-group marker, and serialization: `repo://lib/features/groups/models/group.dart#L6-L51`
- Transaction payer/split maps, currency, and serialization: `repo://lib/features/expenses/models/transaction.dart#L9-L87`
- Typed boxes, CRUD behavior, group transaction cleanup, and ordering: `repo://lib/services/storage/local_storage_service.dart#L6-L21`, `repo://lib/services/storage/local_storage_service.dart#L89-L133`
- Backup schema and replace/merge import behavior: `repo://lib/services/storage/local_storage_service.dart#L153-L208`
- Hive adapter registration and box opening: `repo://lib/main.dart#L12-L36`
