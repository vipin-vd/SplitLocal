---
type: integration
title: Contacts and Sharing Integrations
description: SplitLocal integrates with device contacts for selecting members and with WhatsApp through encoded external URLs. Both integrations are wrapped in services and expose permission, validation, and launch failure behavior to the app.
tags: [contacts, whatsapp, permissions, platform, sharing]
verified:
  - by: openwiki/0.11.0
    at: 2026-12-27T06:38:53.572Z
sources:
  - id: openwiki-source-b849f76e187ecb8ae7a3ed77
    resource: repo://android/app/src/main/AndroidManifest.xml
  - id: openwiki-source-5fc5b8c2b5fdb81194cc99bc
    resource: repo://ios/Runner/Info.plist
  - id: openwiki-source-7a26884d05536f9e2e5237d6
    resource: repo://lib/services/contacts_service.dart
  - id: openwiki-source-d727139d307243d45205186f
    resource: repo://lib/services/whatsapp_service.dart
generated: { by: "codex", at: "2026-12-27T06:38:53.572Z" }
---

# Contacts and Sharing Integrations

## Contacts

`ContactsService` is the boundary for reading the device address book. It
requests read permission before picking or searching contacts; denied access
returns `null` for the picker and an empty list for searches and full-list
reads. The native picker requests name and phone properties and returns the
display name, first phone number, all phone numbers, and the primary number.
Search is case-insensitive over display names.

The app also supports manual member creation. The dialog validates that a name
exists, accepts an optional phone number, creates a local `User` with a UUID,
and returns it to the calling flow. The phone field is optional for membership
but is needed for WhatsApp sharing.

## WhatsApp sharing

`WhatsAppService` receives `DebtCalculatorService` through dependency
injection. It builds balance reminders, group summaries, and simplified debt
plans as readable text. A share operation removes non-digits from the phone
number, URL-encodes the message, constructs a `https://wa.me/<number>?text=...`
URL, and launches it as an external application. If the URL cannot be launched,
the service throws an explicit error; a balance reminder also rejects users
without a phone number.

Messages distinguish positive, negative, and zero balances and include the
group name and currency. Group summaries list each known user's owed, owing, or
settled state. Settlement messages list each proposed transfer.

## Platform permissions

Android declares `READ_CONTACTS`. iOS declares `NSContactsUsageDescription` with
the user-facing reason for selecting friends. Runtime permission results still
control whether contact reads proceed, so a manifest declaration alone does not
grant access.

## Integration boundary

Feature widgets and providers should call these services rather than invoking
platform APIs directly. The service boundary keeps permission handling,
normalization, message construction, and external URL launching testable and
isolated from the expense and group UI.

## Evidence

- Contact permission, picker normalization, search, and denial behavior: `repo://lib/services/contacts_service.dart#L3-L72`
- Manual member validation and UUID creation: `repo://lib/features/groups/widgets/add_member_manually_dialog.dart#L13-L39`, `repo://lib/features/groups/widgets/add_member_manually_dialog.dart#L51-L88`
- WhatsApp URL construction and launch failure: `repo://lib/services/whatsapp_service.dart#L10-L25`, `repo://lib/services/whatsapp_service.dart#L193-L205`
- Balance, group-summary, and settlement message generation: `repo://lib/services/whatsapp_service.dart#L27-L190`
- Android and iOS contact permission declarations: `repo://android/app/src/main/AndroidManifest.xml#L1-L3`, `repo://ios/Runner/Info.plist#L27-L30`
