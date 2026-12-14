
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/main.dart';

void main() {
  testWidgets('Hotel reservation app loads',
      (WidgetTester tester) async {
    await tester.pumpWidget(const HotelReservationApp());

    expect(find.text('Create Account'), findsNWidgets(2));
    expect(find.text('Sign Up'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
  });
}
