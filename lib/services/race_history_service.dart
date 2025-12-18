import 'package:cloud_firestore/cloud_firestore.dart';

class RaceHistoryService {
  final CollectionReference raceHistory =
  FirebaseFirestore.instance.collection('race_history');

  /// Add race result (Admin)
  Future<void> addRaceHistory({
    required String userId,
    required String raceDate,
    required int kartNumber,
    required double bestLap,
    required int position,
  }) async {
    await raceHistory.add({
      'userId': userId,
      'raceDate': raceDate,
      'kartNumber': kartNumber,
      'bestLap': bestLap,
      'position': position,
      'createdAt': Timestamp.now(),
    });
  }

  /// Get race history for a user
  Stream<QuerySnapshot> getUserRaceHistory(String userId) {
    return raceHistory
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}
