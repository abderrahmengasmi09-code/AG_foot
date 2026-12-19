import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/state/app_state.dart';

class LeaguesScreen extends StatelessWidget {
  const LeaguesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    const items = [
      'دوري أبطال أوروبا', 'دوري أبطال إفريقيا', 'الدوري الإنجليزي الممتاز',
      'الدوري الإسباني', 'الدوري الإيطالي', 'الدوري الألماني', 'الدوري الفرنسي',
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('البطولات')),
      body: ListView(
        children: [
          for (final n in items)
            ListTile(
              leading: const Icon(Icons.emoji_events_outlined),
              title: Text(n),
              trailing: const Icon(Icons.chevron_left),
            ),
        ],
      ),
    );
  }
}

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final favs = context.watch<AppState>().favoriteTeams;
    return Scaffold(
      appBar: AppBar(title: const Text('المفضلة')),
      body: favs.isEmpty
          ? const Center(child: Text('لم تضف أي فريق أو بطولة بعد'))
          : ListView(children: [for (final t in favs) ListTile(title: Text(t))]),
    );
  }
}
