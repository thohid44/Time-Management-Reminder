import 'package:flutter_test/flutter_test.dart';
import 'package:note_alarm_app/app.dart';
import 'package:note_alarm_app/core/constants/app_strings.dart';

void main() {
  testWidgets('App shows splash then navigates to onboarding', (tester) async {
    await tester.pumpWidget(const App());
    await tester.pump();

    expect(find.text(AppStrings.appName), findsOneWidget);
    expect(find.text(AppStrings.appTagline), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    expect(find.text('Capture Ideas'), findsOneWidget);
    expect(find.text(AppStrings.skip), findsOneWidget);
  });

  testWidgets('Skip onboarding reaches home dashboard', (tester) async {
    await tester.pumpWidget(const App());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.skip));
    await tester.pumpAndSettle();

    expect(find.text('Alex'), findsOneWidget);
    expect(find.text('New Note'), findsWidgets);
    expect(find.text("Today's Reminders"), findsOneWidget);
    expect(find.text("Today's Tasks"), findsOneWidget);
  });

  testWidgets('Settings tab shows theme controls', (tester) async {
    await tester.pumpWidget(const App());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.skip));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.settings));
    await tester.pumpAndSettle();

    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('Light'), findsOneWidget);
    expect(find.text('Dark'), findsOneWidget);
    expect(find.text('System'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
  });
}
