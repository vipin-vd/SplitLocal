# Files

- [Domain Models and Persistence](data-models.md) - SplitLocal models users, groups, and transactions as Hive-persisted, JSON-serializable entities. This page explains the identifiers, relationships, currency fields, and storage invariants that support expense sharing.
- [Architecture Overview](overview.md) - SplitLocal is an offline-first Flutter application organized by feature, with Riverpod providers and services between the UI and Hive persistence. Startup opens the local database before the app chooses onboarding or the main home screen.
