import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RaceHistoryScreen extends StatelessWidget {
  const RaceHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Race History')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('race_history')
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading race history'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final history = snapshot.data!.docs;

          if (history.isEmpty) {
            return const Center(child: Text('No race history available'));
          }

          return ListView.builder(
            itemCount: history.length,
            itemBuilder: (context, index) {
              final data = history[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(data['position'].toString()),
                  ),
                  title: Text('User ID: ${data['userId']}'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Kart Number: ${data['kartNumber']}'),
                      Text('Best Lap: ${data['bestLap']} sec'),
                      Text('Race Date: ${data['raceDate']}'),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
