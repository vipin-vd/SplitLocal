import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:splitlocal/features/expenses/models/split_mode.dart';
import 'package:splitlocal/features/expenses/screens/split_method_screen.dart';
import 'package:splitlocal/features/groups/models/user.dart';

void main() {
  final members = [
    User(id: 'u1', name: 'Alice', createdAt: DateTime(2026)),
    User(id: 'u2', name: 'Bob', createdAt: DateTime(2026)),
    User(id: 'u3', name: 'Charlie', createdAt: DateTime(2026)),
  ];

  Future<Map<String, dynamic>?> openAndSave(
    WidgetTester tester, {
    required SplitMode initialMode,
    required Map<String, double> initialSplits,
    required double totalAmount,
    required Future<void> Function() interact,
  }) async {
    Map<String, dynamic>? poppedResult;

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () async {
                    poppedResult = await Navigator.push<Map<String, dynamic>>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SplitMethodScreen(
                          members: members,
                          initialMode: initialMode,
                          initialSplits: initialSplits,
                          totalAmount: totalAmount,
                          deviceOwnerId: 'u1',
                          currencyCode: 'INR',
                        ),
                      ),
                    );
                  },
                  child: const Text('Open Split'),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open Split'));
    await tester.pumpAndSettle();
    await interact();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    return poppedResult;
  }

  List<String> fieldTexts(WidgetTester tester) => tester
      .widgetList<TextFormField>(find.byType(TextFormField))
      .map((field) => field.controller!.text)
      .toList();

  testWidgets('percent split values survive Done and reopening UI',
      (tester) async {
    const totalAmount = 1000.0;
    final firstResult = await openAndSave(
      tester,
      initialMode: SplitMode.equal,
      initialSplits: {'u1': 333.33, 'u2': 333.33, 'u3': 333.34},
      totalAmount: totalAmount,
      interact: () async {
        await tester.tap(find.widgetWithText(ChoiceChip, 'percent'));
        await tester.pumpAndSettle();

        final fields = find.byType(TextFormField);
        await tester.enterText(fields.at(0), '20');
        await tester.enterText(fields.at(1), '30');
        await tester.enterText(fields.at(2), '50');
        await tester.pumpAndSettle();
      },
    );

    expect(firstResult, isNotNull);
    expect(firstResult!['mode'], SplitMode.percent);
    expect(firstResult['splits'], {'u1': 200.0, 'u2': 300.0, 'u3': 500.0});
    expect(firstResult['splitInputs'], {'u1': 20.0, 'u2': 30.0, 'u3': 50.0});

    await openAndSave(
      tester,
      initialMode: firstResult['mode'] as SplitMode,
      initialSplits: Map<String, double>.from(
        firstResult['splitInputs'] as Map<String, double>,
      ),
      totalAmount: totalAmount,
      interact: () async {
        expect(fieldTexts(tester), ['20', '30', '50']);
        expect(find.text('Perfectly split'), findsOneWidget);
      },
    );
  });

  testWidgets('shares split values including 0 survive Done and reopening UI',
      (tester) async {
    const totalAmount = 300.0;
    final firstResult = await openAndSave(
      tester,
      initialMode: SplitMode.equal,
      initialSplits: {'u1': 100.0, 'u2': 100.0, 'u3': 100.0},
      totalAmount: totalAmount,
      interact: () async {
        await tester.tap(find.widgetWithText(ChoiceChip, 'shares'));
        await tester.pumpAndSettle();

        expect(fieldTexts(tester), ['1', '1', '1']);
        final fields = find.byType(TextFormField);
        await tester.enterText(fields.at(0), '2');
        await tester.enterText(fields.at(1), '1');
        await tester.enterText(fields.at(2), '0');
        await tester.pumpAndSettle();
      },
    );

    expect(firstResult, isNotNull);
    expect(firstResult!['mode'], SplitMode.shares);
    expect(firstResult['splits'], {'u1': 200.0, 'u2': 100.0, 'u3': 0.0});
    expect(firstResult['splitInputs'], {'u1': 2.0, 'u2': 1.0, 'u3': 0.0});

    await openAndSave(
      tester,
      initialMode: firstResult['mode'] as SplitMode,
      initialSplits: Map<String, double>.from(
        firstResult['splitInputs'] as Map<String, double>,
      ),
      totalAmount: totalAmount,
      interact: () async {
        expect(fieldTexts(tester), ['2', '1', '0']);
        expect(find.text('Total Shares:'), findsOneWidget);
        expect(find.text('3'), findsOneWidget);
      },
    );
  });
}
