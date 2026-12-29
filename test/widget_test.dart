import 'package:awsome_places/constants/app_colors.dart';
import 'package:awsome_places/main.dart';
import 'package:awsome_places/pages/cultural.dart';
import 'package:awsome_places/pages/landmarks.dart';
import 'package:awsome_places/pages/tour.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('HomePage renders categories and navigates to Landmarks', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Awesome'), findsOneWidget);
    expect(find.text('Places'), findsOneWidget);
    expect(find.text('Natural Wonders'), findsOneWidget);
    expect(find.text('Nightlife'), findsOneWidget);
    expect(find.text('Landmarks'), findsOneWidget);
    expect(find.text('Cultural'), findsOneWidget);

    await tester.ensureVisible(find.text('Landmarks'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Landmarks'));
    await tester.pumpAndSettle();

    expect(find.byType(Landmarks), findsOneWidget);
    expect(find.text('Landmarks Place-1'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    expect(find.text('Awesome'), findsOneWidget);
  });

  testWidgets(
    'Cultural page allows selecting a star rating and submitting feedback',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: Cultural()));

      final fifthStar = find.byIcon(Icons.star_rounded).at(4);
      await tester.ensureVisible(fifthStar);
      await tester.pumpAndSettle();
      await tester.tap(fifthStar);
      await tester.pump();

      final starWidgets = tester
          .widgetList<Icon>(find.byIcon(Icons.star_rounded))
          .toList();
      expect(
        starWidgets.every((icon) => icon.color == AppColors.brightYellow),
        isTrue,
      );

      await tester.enterText(find.byType(TextField), 'Beautiful place!');
      final submitButton = find.text('Submit');
      await tester.ensureVisible(submitButton);
      await tester.pumpAndSettle();
      await tester.tap(submitButton);
      await tester.pump();

      expect(
        find.text('Thanks! Rated 5/5 and sent your feedback.'),
        findsOneWidget,
      );
    },
  );

  testWidgets('BookTour page updates team size and vehicle selection', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: BookTour()));

    expect(find.text('3'), findsOneWidget);

    final addButton = find.text('Add  +');
    await tester.ensureVisible(addButton);
    await tester.pumpAndSettle();
    await tester.tap(addButton);
    await tester.pump();
    expect(find.text('4'), findsOneWidget);

    await tester.tap(find.text('Remove  -'));
    await tester.pump();
    expect(find.text('3'), findsOneWidget);

    await tester.ensureVisible(find.text('Bike'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bike'));
    await tester.pump();

    await tester.enterText(find.byType(TextField).first, 'Alex');
    await tester.enterText(find.byType(TextField).at(1), 'Canada');
    final submitButton = find.text('Submit');
    await tester.ensureVisible(submitButton);
    await tester.pumpAndSettle();
    await tester.tap(submitButton);
    await tester.pump();

    expect(find.text('Booked Bike for 3 (Alex, Canada).'), findsOneWidget);
  });
}
