import 'package:flutter/material.dart';
import '../domain/entities.dart';
import 'matches_screen.dart';

class MatchDetailsScreen extends StatelessWidget {
  final FootballMatch match;
  const MatchDetailsScreen({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final score = match.homeScore == null ? 'VS' : '${match.homeScore} - ${match.awayScore}';
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('مركز المباراة'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'الأحداث'),
              Tab(text: 'التشكيلة'),
              Tab(text: 'الإحصائيات'),
              Tab(text: 'الترتيب'),
            ],
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(children: [TeamBadge(match.home, size: 52), const SizedBox(height: 6), Text(match.home.name)]),
                  Text(score, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                  Column(children: [TeamBadge(match.away, size: 52), const SizedBox(height: 6), Text(match.away.name)]),
                ],
              ),
            ),
            const Expanded(
              child: TabBarView(
                children: [
                  Center(child: Text('الأحداث والملخص — قريباً')),
                  Center(child: Text('التشكيلة على أرض الملعب — قريباً')),
                  Center(child: Text('الإحصائيات — قريباً')),
                  Center(child: Text('جدول الترتيب — قريباً')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
