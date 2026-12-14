
import 'package:cloud_firestore/cloud_firestore.dart';

class HotelService {
  final CollectionReference<Map<String, dynamic>> _hotels =
      FirebaseFirestore.instance.collection('hotels');

  Future<List<Map<String, dynamic>>> getHotels() async {
    final snapshot = await _hotels.get();

    return snapshot.docs.map((doc) {
      return {
        'id': doc.id,
        ...doc.data(),
      };
    }).toList();
  }
}
