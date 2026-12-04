import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../data/spot_data.dart';
import '../services/app_state.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController _mapController = MapController();

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final activeSpot = appState.selectedSpot ?? kSpotList.first;
    final isVisited = appState.visitedSpotIds.contains(activeSpot.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Peta Spot')),
      body: Column(
        children: [
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: LatLng(activeSpot.latitude, activeSpot.longitude),
                initialZoom: 14.5,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.jejak_kopi_ruang_baca',
                ),
                MarkerLayer(
                  markers: kSpotList.map((spot) {
                    final selected = spot.id == activeSpot.id;
                    return Marker(
                      point: LatLng(spot.latitude, spot.longitude),
                      width: 48,
                      height: 48,
                      child: GestureDetector(
                        onTap: () {
                          appState.selectSpot(spot);
                          _mapController.move(
                            LatLng(spot.latitude, spot.longitude),
                            15.0,
                          );
                        },
                        child: Icon(
                          Icons.location_pin,
                          size: selected ? 44 : 36,
                          color: selected ? Colors.red : const Color(0xFF5D4037),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          Card(
            margin: const EdgeInsets.all(12),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activeSpot.name,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text('${activeSpot.category} • ${activeSpot.area}'),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Lencana: ${activeSpot.badgeTitle}'),
                      FilledButton.icon(
                        onPressed: () => appState.toggleVisited(activeSpot.id),
                        icon: Icon(isVisited ? Icons.check : Icons.add_location_alt),
                        label: Text(isVisited ? 'Sudah Dikunjungi' : 'Tandai Kunjungan'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
