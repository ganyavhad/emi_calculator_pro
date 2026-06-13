import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:emi_calculator_pro/main.dart';

void main() {
  testWidgets('renders dashboard and solves alternate modes', (tester) async {
    tester.view.physicalSize = const Size(1800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const EmiCalculatorProApp());
    await tester.pumpAndSettle();

    expect(find.text('EMI Calculator'), findsWidgets);
    expect(find.byKey(const Key('emiValue')), findsOneWidget);
    expect(find.textContaining(rupee), findsWidgets);

    await tester.tap(find.byKey(const Key('mode-tenure')).first);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('knownEmiInput')).first,
      '9000',
    );
    await tester.ensureVisible(find.byKey(const Key('calculateButton')).first);
    await tester.tap(find.byKey(const Key('calculateButton')).first);
    await tester.pumpAndSettle();

    expect(find.textContaining('yr'), findsWidgets);

    await tester.tap(find.byKey(const Key('mode-rate')).first);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('knownEmiInput')).first,
      '8678',
    );
    await tester.ensureVisible(find.byKey(const Key('calculateButton')).first);
    await tester.tap(find.byKey(const Key('calculateButton')).first);
    await tester.pumpAndSettle();

    expect(find.textContaining('% p.a.'), findsWidgets);

    await tester.tap(find.byKey(const Key('tab-history')).first);
    await tester.pumpAndSettle();
    expect(find.text('History'), findsWidgets);
  });
}
