import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Leaderboard')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('live_timings')
            .orderBy('lapTime')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading leaderboard'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final leaderboard = snapshot.data!.docs;

          if (leaderboard.isEmpty) {
            return const Center(child: Text('No leaderboard data'));
          }

          return ListView.builder(
            itemCount: leaderboard.length,
            itemBuilder: (context, index) {
              final data = leaderboard[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                    index == 0 ? Colors.amber : Colors.grey.shade300,
                    child: Text('${index + 1}'),
                  ),
                  title: Text(data['driverName']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Kart: ${data['kartNumber']}'),
                      Text('Lap Time: ${data['lapTime']} sec'),
                    ],
                  ),
                  trailing: index == 0
                      ? const Icon(Icons.emoji_events, color: Colors.orange)
                      : null,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
