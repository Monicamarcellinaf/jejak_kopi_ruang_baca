import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/spot_data.dart';
import '../services/app_state.dart';

class BadgeScreen extends StatelessWidget {
  const BadgeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Lencana')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Lencana Terbuka: ${appState.unlockedBadgeCount} / ${appState.totalBadgeCount}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: kSpotList.length,
              itemBuilder: (context, index) {
                final spot = kSpotList[index];
                final unlocked = appState.visitedSpotIds.contains(spot.id);

                return ListTile(
                  leading: Icon(
                    Icons.workspace_premium,
                    color: unlocked ? Colors.amber[700] : Colors.grey,
                  ),
                  title: Text(spot.badgeTitle),
                  subtitle: Text(unlocked ? 'Tercapai dari ${spot.name}' : 'Tandai kunjungan di tab Eksplor atau Peta'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
