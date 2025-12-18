import 'package:flutter/material.dart';

class CustomerDashboard extends StatelessWidget {
  const CustomerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Horizon GO'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          )
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _menuCard(
            context,
            title: 'Book Race',
            icon: Icons.calendar_month,
            onTap: () {
              Navigator.pushNamed(context, '/booking');
            },
          ),
          _menuCard(
            context,
            title: 'Live Timing',
            icon: Icons.timer,
            onTap: () {
              Navigator.pushNamed(context, '/liveTiming');
            },
          ),
          _menuCard(
            context,
            title: 'Leaderboard',
            icon: Icons.emoji_events,
            onTap: () {
              Navigator.pushNamed(context, '/leaderboard');
            },
          ),
          _menuCard(
            context,
            title: 'Race History',
            icon: Icons.history,
            onTap: () {
              Navigator.pushNamed(context, '/raceHistory');
            },
          ),
        ],
      ),
    );
  }

  Widget _menuCard(
      BuildContext context, {
        required String title,
        required IconData icon,
        required VoidCallback onTap,
      }) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 4,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
