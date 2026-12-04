import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/app_state.dart';
import '../services/auth_service.dart';
import 'login_screen.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = context.watch<AuthService>();
    final appState = context.watch<AppState>();
    final activeEmail = authService.currentEmail ?? 'monica@example.com';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Jejak Kopi & Ruang Baca',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Aplikasi pencatat kunjungan kedai kopi dan ruang baca, '
                    'penjelajahan peta interaktif, serta pengumpulan lencana '
                    'pencapaian.',
                  ),
                  const SizedBox(height: 12),
                  Text('Akun aktif: $activeEmail'),
                  Text('Total kunjungan tercatat: ${appState.visitedCount}'),
                  Text('Lencana terbuka: ${appState.unlockedBadgesCount}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Card(
            child: ListTile(
              leading: Icon(Icons.copyright),
              title: Text('Copyright'),
              subtitle: Text('Copyright by Monica_24552011249'),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              authService.logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ],
      ),
    );
  }
}
