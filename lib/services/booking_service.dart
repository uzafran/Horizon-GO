import 'package:cloud_firestore/cloud_firestore.dart';

class BookingService {
  final CollectionReference bookings =
  FirebaseFirestore.instance.collection('bookings');

  /// Create new booking
  Future<void> createBooking({
    required String userId,
    required String name,
    required String date,
    required String time,
  }) async {
    await bookings.add({
      'userId': userId,
      'name': name,
      'date': date,
      'time': time,
      'status': 'confirmed',
      'createdAt': Timestamp.now(),
    });
  }

  /// Get all bookings (Admin)
  Stream<QuerySnapshot> getAllBookings() {
    return bookings.orderBy('createdAt', descending: true).snapshots();
  }

  /// Get bookings for one user (Customer)
  Stream<QuerySnapshot> getUserBookings(String userId) {
    return bookings
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}
