---
type: testing
title: Testing Strategy
description: SplitLocal's tests concentrate on debt mathematics, payment settlement, split-mode validation, currency isolation, and selected widget behavior. The suite is run through Flutter test and is part of CI after code generation and analysis.
tags: [testing, unit-tests, widget-tests, balances, currency]
verified:
  - by: openwiki/0.11.0
    at: 2026-12-27T06:38:53.572Z
sources:
  - id: openwiki-source-164e2da859b5277df81c7d94
    resource: repo://.github/workflows/ci.yml
  - id: openwiki-source-60029bc27d5c7e4834c1f10f
    resource: repo://test/features/expenses/providers/split_method_provider_logic_test.dart
  - id: openwiki-source-1ee5abf40eb18093f72e8abd
    resource: repo://test/features/multi_currency_test.dart
  - id: openwiki-source-eae2c1b533db4bd50afe8142
    resource: repo://test/services/debt_calculator_service_test.dart
generated: { by: "codex", at: "2026-12-27T06:38:53.572Z" }
---

# Testing Strategy

## Domain and service tests

`test/services/debt_calculator_service_test.dart` covers the core balance
algorithm: single- and multi-payer expenses, payment settlement, simple and
complex debt simplification, total group spend, total paid, and total share.
`payment_logic_verification_test.dart` adds a focused partial/full settlement
check.

These tests protect the most consequential business invariant: expenses affect
who paid and who owes, while payments settle debt without being counted as new
group spend.

## Split-flow provider tests

`split_method_provider_logic_test.dart` exercises unequal, percentage, and
shares validation; member filtering; and round-trip recovery of raw percentage
and share inputs, including zero shares. These tests cover provider-level logic
without requiring the complete Flutter screen.

## Currency tests

`multi_currency_test.dart` verifies single- and multi-currency totals, net
balances, and simplified debts. It specifically checks that debt calculations
do not mix currencies, and covers the friend-group account-default currency
rule and per-currency friend balances.

## Widget tests

`split_method_screen_test.dart` verifies that percentage and shares values
survive completing the screen and reopening it. The expense-details sheet also
has a widget test, while the default `widget_test.dart` is currently a
placeholder with its sample counter test commented out.

## Validation boundary

Run all tests with `flutter test`; use a file path for a focused run and
`flutter test --coverage` when a coverage report is needed. CI runs the complete
suite after formatting and analysis. New behavior should add coverage at the
lowest useful layer—pure service/provider tests for calculations and widget
tests for state-preserving interactions.

## Evidence

- Debt and payment test cases: `repo://test/services/debt_calculator_service_test.dart#L8-L245`, `repo://test/services/payment_logic_verification_test.dart#L8-L60`
- Split validation and round-trip tests: `repo://test/features/expenses/providers/split_method_provider_logic_test.dart#L10-L258`
- Split screen interaction tests: `repo://test/features/expenses/screens/split_method_screen_test.dart#L68-L144`
- Multi-currency and friend-group currency tests: `repo://test/features/multi_currency_test.dart#L9-L229`
- Placeholder widget smoke test and CI test command: `repo://test/widget_test.dart#L8-L25`, `repo://.github/workflows/ci.yml#L36-L40`
