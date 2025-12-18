import 'package:cloud_firestore/cloud_firestore.dart';

class LeaderboardService {
  final CollectionReference leaderboard =
  FirebaseFirestore.instance.collection('leaderboard');

  /// Add or update leaderboard record
  Future<void> addLeaderboardRecord({
    required String driverName,
    required double bestLap,
    required int totalRaces,
  }) async {
    await leaderboard.add({
      'driverName': driverName,
      'bestLap': bestLap,
      'totalRaces': totalRaces,
      'updatedAt': Timestamp.now(),
    });
  }

  /// Get leaderboard sorted by best lap
  Stream<QuerySnapshot> getLeaderboard() {
    return leaderboard.orderBy('bestLap').snapshots();
  }
}
