---
type: workflow
title: Backup and Restore
description: SplitLocal exports core domain data as JSON, shares it as a file or copies it to the clipboard, and restores it through validated replace or merge paths. Provider invalidation makes restored data visible to the UI.
tags: [backup, restore, json, clipboard, import]
verified:
  - by: openwiki/0.11.0
    at: 2026-12-27T06:38:53.572Z
sources:
  - id: openwiki-source-1c938622e87335f06d9db103
    resource: repo://lib/features/settings/providers/backup_restore_provider.dart
  - id: openwiki-source-7f8b29092d296674c4715c73
    resource: repo://lib/features/settings/screens/backup_restore_screen.dart
  - id: openwiki-source-a3b860e5416d8271ab55d2e3
    resource: repo://lib/services/export_import_service.dart
generated: { by: "codex", at: "2026-12-27T06:38:53.572Z" }
---

# Backup and Restore

## Export paths

The backup screen offers file export and clipboard export. File export obtains
the storage snapshot, optionally filters it to one group, pretty-prints JSON,
writes a timestamped file in the temporary directory, and invokes the platform
share sheet. Clipboard export serializes the full snapshot or a selected group
and writes the JSON to the system clipboard.

The exported core payload contains a version, export timestamp, users, groups,
and transactions. Group export keeps only that group's members, group record,
and transactions, and fails if the group is not found.

## Import validation and modes

File import restricts the picker to JSON files. Text import decodes the supplied
string. Both paths require a version plus list-valued users, groups, and
transactions fields before writing anything. A cancelled file picker returns
without changing data.

Replace mode calls `LocalStorageService.importFromJson`, which clears existing
core boxes and restores the decoded entities. Merge mode builds a combined
snapshot and skips users, groups, and transactions whose IDs already exist;
new records are then imported. Invalid input and IO failures are converted into
user-facing error state by the notifier.

## UI and state lifecycle

`BackupRestore` owns a processing flag, import text controller, and success/error
messages. The screen disables its controls and shows a progress indicator while
an operation runs, offers merge/replace choice dialogs, and displays messages as
snackbars. After either import path succeeds, the notifier invalidates users,
groups, and transactions providers so the current screens reload restored data.

## Safety expectation

Replace import overwrites core domain data, so the screen warns users to keep
backups safe. The merge/replace choice is explicit rather than implicit, and
the service validates the top-level schema before invoking storage writes.

## Evidence

- File export, group filtering, share, and error handling: `repo://lib/services/export_import_service.dart#L14-L55`, `repo://lib/services/export_import_service.dart#L98-L133`
- File/text import validation and replace/merge dispatch: `repo://lib/services/export_import_service.dart#L57-L96`, `repo://lib/services/export_import_service.dart#L135-L189`, `repo://lib/services/export_import_service.dart#L199-L221`
- Clipboard and file actions in the screen: `repo://lib/features/settings/screens/backup_restore_screen.dart#L29-L51`, `repo://lib/features/settings/screens/backup_restore_screen.dart#L90-L151`
- Processing state, messages, and provider invalidation: `repo://lib/features/settings/providers/backup_restore_provider.dart#L42-L145`
- Replace-mode storage semantics: `repo://lib/services/storage/local_storage_service.dart#L166-L208`
