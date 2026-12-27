---
type: workflow
title: Balances and Settlement
description: SplitLocal derives balances from transaction payer and split maps, simplifies debts with a greedy matching algorithm, and records settlements as payment transactions. Currency-aware providers keep dashboard and group calculations separated by currency.
tags: [balances, debt, settlement, currency, calculations]
verified:
  - by: openwiki/0.11.0
    at: 2026-12-27T06:38:53.572Z
sources:
  - id: openwiki-source-49794146274c466aed02b7b5
    resource: repo://lib/features/expenses/providers/settle_up_provider.dart
  - id: openwiki-source-89e39cc52433b514b24de0f5
    resource: repo://lib/services/debt_calculator_service.dart
  - id: openwiki-source-e616acca4631bc0fdb2319aa
    resource: repo://lib/shared/providers/net_totals_provider.dart
generated: { by: "codex", at: "2026-12-27T06:38:53.572Z" }
---

# Balances and Settlement

## Net balances

`DebtCalculatorService.computeNetBalances` treats an expense as money paid by
the payer maps minus money owed in the split maps. Payments are processed as
the payer and recipient entries in the transaction, reducing the outstanding
relationship represented by the transaction history. `getActualDebts` provides
the pairwise view, allocating an expense participant's share across payers and
representing payments as debt reductions.

Group providers derive transactions from the selected group and feed them to
the calculator for net balances, spend, category totals, and recurring expense
views. The global totals provider filters transactions to the dashboard
currency, then computes bilateral balances relative to the device owner.

## Currency isolation

Currency-aware calculator methods return spend by currency and balances nested
by user and currency. A transaction-level currency wins; otherwise the caller's
default currency is used, with INR as the final fallback. This keeps totals and
settlement calculations from combining amounts that are not comparable.

## Debt simplification

` simplifyDebts` separates non-zero net balances into debtors and creditors,
sorts each by magnitude, and repeatedly matches the largest remaining debtor
and creditor. It emits the minimum of the two balances as a transfer, updates
both sides, and advances a side once it is settled within the rounding
tolerance. The result is a compact settlement plan represented by `DebtDetail`.

## Recording a settlement

The settle-up form validates the form, requires distinct payer and recipient,
requires a device owner, parses the amount, and creates a payment transaction
whose payer and split maps contain the same amount on opposite users. It writes
through `transactionsProvider`, so saved settlements participate in subsequent
balance recomputation.

## Evidence

- Net balance and actual debt semantics: `repo://lib/services/debt_calculator_service.dart#L21-L120`
- Greedy debt simplification: `repo://lib/services/debt_calculator_service.dart#L122-L193`
- Currency-grouped spend and balances: `repo://lib/services/debt_calculator_service.dart#L196-L261`
- Group-derived balance providers: `repo://lib/features/expenses/providers/transactions_provider.dart#L36-L88`
- Dashboard currency filtering and owner-relative totals: `repo://lib/shared/providers/net_totals_provider.dart#L10-L81`
- Settlement validation and payment transaction creation: `repo://lib/features/expenses/providers/settle_up_provider.dart#L89-L137`
