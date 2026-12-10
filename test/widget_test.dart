
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/main.dart';

void main() {
  testWidgets('Hotel reservation app loads',
      (WidgetTester tester) async {
    await tester.pumpWidget(const HotelReservationApp());

    expect(find.text('Hotel Reservation'), findsOneWidget);
    expect(find.text('Book Your Stay'), findsOneWidget);
    expect(find.text('Guest Name'), findsOneWidget);
  });
}
