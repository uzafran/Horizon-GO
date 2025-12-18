import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LiveTimingScreen extends StatelessWidget {
  const LiveTimingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Timing')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('live_timings')
            .orderBy('position')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading live timing'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final timings = snapshot.data!.docs;

          if (timings.isEmpty) {
            return const Center(child: Text('No live timing data'));
          }

          return ListView.builder(
            itemCount: timings.length,
            itemBuilder: (context, index) {
              final data = timings[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(data['position'].toString()),
                  ),
                  title: Text(data['driverName']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Kart: ${data['kartNumber']}'),
                      Text('Lap Time: ${data['lapTime']} sec'),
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
