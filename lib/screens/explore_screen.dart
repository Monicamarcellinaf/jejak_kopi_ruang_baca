import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/spot_data.dart';
import '../services/app_state.dart';

class ExploreScreen extends StatelessWidget {
  final VoidCallback? onViewOnMap;

  const ExploreScreen({super.key, this.onViewOnMap});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Eksplor Spot')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: kSpotList.length,
        itemBuilder: (context, index) {
          final spot = kSpotList[index];
          final visited = appState.visitedSpotIds.contains(spot.id);

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text(spot.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${spot.category} • ${spot.area}\n${spot.description}'),
              isThreeLine: true,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Lihat di Peta',
                    icon: const Icon(Icons.location_on, color: Color(0xFF5D4037)),
                    onPressed: () {
                      appState.selectSpot(spot);
                      onViewOnMap?.call();
                    },
                  ),
                  IconButton(
                    tooltip: 'Tandai Kunjungan',
                    icon: Icon(
                      visited ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: visited ? Colors.green : Colors.grey,
                    ),
                    onPressed: () => appState.toggleVisited(spot.id),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
