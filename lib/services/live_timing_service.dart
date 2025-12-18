import 'package:cloud_firestore/cloud_firestore.dart';

class LiveTimingService {
  final CollectionReference liveTimings =
  FirebaseFirestore.instance.collection('live_timings');

  /// Admin: add or update live timing
  Future<void> uploadTiming({
    required int kartNumber,
    required String driverName,
    required double lapTime,
    required int position,
  }) async {
    await liveTimings.add({
      'kartNumber': kartNumber,
      'driverName': driverName,
      'lapTime': lapTime,
      'position': position,
      'updatedAt': Timestamp.now(),
    });
  }

  /// Customer: real-time timing stream
  Stream<QuerySnapshot> getLiveTimings() {
    return liveTimings.orderBy('position').snapshots();
  }
}
