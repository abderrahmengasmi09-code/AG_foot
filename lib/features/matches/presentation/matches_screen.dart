import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import '../../../core/theme/app_theme.dart';
import '../data/mock_data.dart';
import '../domain/entities.dart';
import 'match_details_screen.dart';

Class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});
  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  late DateTime selected;
  DateTime get today {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  @override
  void initState() {
    super.initState();
    selected = today;
  }

  bool _same(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: selected,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      locale: const Locale('ar'),
    );
    if (d != null) setState(() => selected = d);
  }

  @override
  Widget build(BuildContext context) {
    final leagues = mockLeagues(selected);
    final yesterday = today.subtract(const Duration(days: 1));
    final tomorrow = today.add(const Duration(days: 1));
    final chips = <MapEntry<String, DateTime>>[
      MapEntry('أمس', yesterday),
      MapEntry('اليوم', today),
      MapEntry('غداً', tomorrow),
    ];
    final isCustom = !chips.any((c) => _same(c.value, selected));

    return Scaffold(
      appBar: AppBar(title: const Text('المباريات', style: TextStyle(fontWeight: FontWeight.bold))),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                for (final c in chips)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                    child: ChoiceChip(
                      label: Text(c.key),
                      selected: _same(c.value, selected),
                      onSelected: (_) => setState(() => selected = c.value),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                  child: ActionChip(
                    avatar: const Icon(Icons.calendar_month, size: 18),
                    label: Text(isCustom ? DateFormat('d MMM', 'ar').format(selected) : 'التقويم'),
                    onPressed: _pickDate,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
              itemCount: leagues.length,
              itemBuilder: (_, i) => LeagueCard(league: leagues[i]),
            ),
          ),
          // مكان البنر الإعلاني السفلي (المرحلة 2)
          // const BannerAdSlot(),
        ],
      ),
    );
  }
}

class LeagueCard extends StatelessWidget {
  final League league;
  const LeagueCard({super.key, required this.league});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: Row(
              children: [
                const Icon(Icons.emoji_events_outlined, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(league.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                ),
                Text(league.country, style: TextStyle(fontSize: 12, color: Theme.of(context).hintColor)),
              ],
            ),
          ),
          const Divider(height: 1),
          for (final m in league.matches) MatchRow(match: m),
        ],
      ),
    );
  }
}

class TeamBadge extends StatelessWidget {
  final Team team;
  final double size;
  const TeamBadge(this.team, {super.key, this.size = 30});
  @override
  Widget build(BuildContext context) {
    final c = Color(team.color);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: c,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        team.name.characters.first,
        style: TextStyle(
          color: c.computeLuminance() > 0.5 ? Colors.black : Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: size * 0.45,
        ),
      ),
    );
  }
}

class MatchRow extends StatelessWidget {
  final FootballMatch match;
  const MatchRow({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final live = match.status == MatchStatus.live;
    final scheduled = match.status == MatchStatus.scheduled;
    final scoreStyle = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 16,
      color: live ? AppColors.live : null,
    );

    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => MatchDetailsScreen(match: match)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            // حالة المباراة (دقيقة / وقت / انتهت)
            SizedBox(
              width: 48,
              child: Text(
                live
                    ? "${match.minute}'"
                    : scheduled
                        ? DateFormat('HH:mm').format(match.kickoff)
                        : 'انتهت',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: live ? FontWeight.bold : FontWeight.normal,
                  color: live ? AppColors.live : Theme.of(context).hintColor,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                children: [
                  _teamLine(match.home, match.homeScore, scoreStyle),
                  const SizedBox(height: 8),
                  _teamLine(match.away, match.awayScore, scoreStyle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _teamLine(Team t, int? score, TextStyle style) => Row(
        children: [
          TeamBadge(t),
          const SizedBox(width: 10),
          Expanded(child: Text(t.name, overflow: TextOverflow.ellipsis)),
          Text(score?.toString() ?? '', style: style),
        ],
      );
}
