
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/booking_form_page.dart';

void main() {
  Future<void> loadBookingForm(WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: BookingFormPage(),
      ),
    );
  }

  testWidgets('AC1: Empty fields display validation errors',
      (tester) async {
    await loadBookingForm(tester);

    await tester.ensureVisible(find.text('Reserve'));
    await tester.tap(find.text('Reserve'));
    await tester.pumpAndSettle();

    expect(find.text('Name must have at least 3 characters'), findsOneWidget);
    expect(find.text('Use 10 or 11 digits, numbers only'), findsOneWidget);
    expect(find.text('Please select a check-in date'), findsOneWidget);
    expect(find.text('Please accept the booking policy'), findsOneWidget);
  });

  testWidgets('AC2: Invalid phone number displays an error',
      (tester) async {
    await loadBookingForm(tester);

    await tester.enterText(find.byType(TextFormField).at(0), 'Deanne');
    await tester.enterText(find.byType(TextFormField).at(1), '12345');

    await tester.ensureVisible(find.text('Reserve'));
    await tester.tap(find.text('Reserve'));
    await tester.pumpAndSettle();

    expect(find.text('Use 10 or 11 digits, numbers only'), findsOneWidget);
  });

  testWidgets('AC3: Short name displays an error',
      (tester) async {
    await loadBookingForm(tester);

    await tester.enterText(find.byType(TextFormField).at(0), 'Jo');
    await tester.enterText(find.byType(TextFormField).at(1), '0123456789');

    await tester.ensureVisible(find.text('Reserve'));
    await tester.tap(find.text('Reserve'));
    await tester.pumpAndSettle();

    expect(find.text('Name must have at least 3 characters'), findsOneWidget);
  });

  testWidgets('AC4: Valid booking opens Choose Your Room',
      (tester) async {
    await loadBookingForm(tester);

    await tester.enterText(find.byType(TextFormField).at(0), 'Deanne');
    await tester.enterText(find.byType(TextFormField).at(1), '0123456789');

    await tester.ensureVisible(find.text('Select Check-in Date'));
    await tester.tap(find.text('Select Check-in Date'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byType(CheckboxListTile));
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Reserve'));
    await tester.tap(find.text('Reserve'));
    await tester.pumpAndSettle();

    expect(find.text('Choose Your Room'), findsOneWidget);
  });

  testWidgets('AC5: Valid name clears the name error',
      (tester) async {
    await loadBookingForm(tester);

    await tester.ensureVisible(find.text('Reserve'));
    await tester.tap(find.text('Reserve'));
    await tester.pumpAndSettle();

    expect(find.text('Name must have at least 3 characters'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Deanne');
    await tester.pumpAndSettle();

    expect(find.text('Name must have at least 3 characters'), findsNothing);
  });
}
