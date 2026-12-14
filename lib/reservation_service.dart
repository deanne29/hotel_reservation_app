
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ReservationService {
  final CollectionReference<Map<String, dynamic>> _reservations =
      FirebaseFirestore.instance.collection('reservations');

  Future<void> addReservation({
    required String guestName,
    required String hotelName,
    required String checkIn,
    required String checkOut,
    required double totalPrice,
  }) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('Please sign in before making a reservation.');
    }

    await _reservations.add({
      'userId': user.uid,
      'guestName': guestName,
      'hotelName': hotelName,
      'checkIn': checkIn,
      'checkOut': checkOut,
      'totalPrice': totalPrice,
      'status': 'Confirmed',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<List<Map<String, dynamic>>> getMyReservations() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception('Please sign in to view your reservations.');
    }

    final snapshot = await _reservations
        .where('userId', isEqualTo: user.uid)
        .get();

    return snapshot.docs.map((doc) {
      return {
        'id': doc.id,
        ...doc.data(),
      };
    }).toList();
  }
}
