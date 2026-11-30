import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:squared/main.dart';

void main() {
  testWidgets('Displays onboarding screen on launch', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SquaredApp()));
    await tester.pumpAndSettle();

    expect(find.text('Split anything, with\nanyone, without limits.'), findsOneWidget);
    expect(find.text('Start with a new group'), findsOneWidget);
    expect(find.text('Import CSV'), findsOneWidget);
    expect(find.text('Join from link'), findsOneWidget);
    expect(find.text('I already have an account'), findsOneWidget);
  });
}
