enum MatchStatus { live, scheduled, finished }

class Team {
  final String name;
  final int color;
  const Team(this.name, this.color);
}

class FootballMatch {
  final String id;
  final Team home;
  final Team away;
  final int? homeScore;
  final int? awayScore;
  final MatchStatus status;
  final int? minute;
  final DateTime kickoff;
  const FootballMatch({
    required this.id,
    required this.home,
    required this.away,
    this.homeScore,
    this.awayScore,
    required this.status,
    this.minute,
    required this.kickoff,
  });
}

class League {
  final String name;
  final String country;
  final List<FootballMatch> matches;
  const League(this.name, this.country, this.matches);
}
