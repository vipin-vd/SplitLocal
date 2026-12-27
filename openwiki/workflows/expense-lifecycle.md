---
type: workflow
title: Expense Creation and Splitting
description: Expense creation is coordinated by an AddExpense Riverpod notifier that selects currency, tracks payers and split inputs, validates totals, constructs a Transaction, and persists it through the transactions provider.
tags: [expenses, splitting, riverpod, validation, currency]
verified:
  - by: openwiki/0.11.0
    at: 2026-12-27T06:38:53.572Z
sources:
  - id: openwiki-source-98856e3ddee9a26f275b9314
    resource: repo://lib/features/expenses/providers/add_expense_form_provider.dart
  - id: openwiki-source-c47208a7ed981cb082fa47bc
    resource: repo://lib/features/expenses/providers/paid_by_provider.dart
  - id: openwiki-source-a0f225f7cdfae307f894d0ee
    resource: repo://lib/features/expenses/providers/split_method_provider.dart
  - id: openwiki-source-211163f3b99eb23fa846de0c
    resource: repo://lib/features/expenses/providers/transactions_provider.dart
generated: { by: "codex", at: "2026-12-27T06:38:53.572Z" }
---

# Expense Creation and Splitting

## Form initialization

`AddExpenseForm` is parameterized by group and optional existing transaction.
It loads the group and preferred account currency, then chooses the account
default for friend groups and the group currency for regular groups. New forms
initialize the device owner as the payer; editing reuses the existing payer,
split, description, note, category, recurring, and timestamp data.

The amount controller listens for changes. For a new single-payer expense it
keeps the device-owner payment aligned with the amount and calculates default
splits. Equal splits divide the amount across members; unequal splits start at
zero; percentage and shares modes derive amounts from their raw inputs.

## Payers and split modes

The paid-by provider supports one payer or multiple payers. In multiple-payer
mode, payer values must sum to the total within 0.01. The split provider
sanitizes unknown member IDs, tracks selected members and raw inputs, and
calculates derived amounts for equal, unequal, percent, and shares modes.

Validation requires at least one selected member for equal mode, exact total
amount for unequal mode, percentages totaling 100, and at least one positive
share for shares mode. `onSave` preserves both calculated currency amounts and
the raw split inputs so percentage/share screens can be reopened faithfully.

## Persistence

On save, the form validates the Flutter form, requires a device owner, checks
that payer and split totals match the expense, removes zero-valued splits, and
constructs an expense `Transaction` with the selected currency and metadata.
Existing transactions are updated; new transactions are added. Both paths go
through `transactionsProvider`, which persists through local storage and
invalidates its state for downstream recalculation.

## Evidence

- Currency selection and form initialization: `repo://lib/features/expenses/providers/add_expense_form_provider.dart#L97-L166`
- Amount-driven default payer and split calculations: `repo://lib/features/expenses/providers/add_expense_form_provider.dart#L169-L241`
- Payer selection and total validation: `repo://lib/features/expenses/providers/paid_by_provider.dart#L40-L119`
- Split modes, derived amounts, and validation: `repo://lib/features/expenses/providers/split_method_provider.dart#L46-L239`
- Expense validation, transaction construction, and persistence: `repo://lib/features/expenses/providers/add_expense_form_provider.dart#L273-L357`
- Transaction provider persistence/invalidation: `repo://lib/features/expenses/providers/transactions_provider.dart#L9-L33`
