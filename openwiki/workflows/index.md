# Files

- [Backup and Restore](backup-restore.md) - SplitLocal exports core domain data as JSON, shares it as a file or copies it to the clipboard, and restores it through validated replace or merge paths. Provider invalidation makes restored data visible to the UI.
- [Balances and Settlement](balances-and-settlement.md) - SplitLocal derives balances from transaction payer and split maps, simplifies debts with a greedy matching algorithm, and records settlements as payment transactions. Currency-aware providers keep dashboard and group calculations separated by currency.
- [Expense Creation and Splitting](expense-lifecycle.md) - Expense creation is coordinated by an AddExpense Riverpod notifier that selects currency, tracks payers and split inputs, validates totals, constructs a Transaction, and persists it through the transactions provider.
