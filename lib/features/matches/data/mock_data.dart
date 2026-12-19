hereimport '../domain/entities.dart';

const _rm = Team('ريال مدريد', 0xFFFFFFFF);
const _bar = Team('برشلونة', 0xFFA50044);
const _mci = Team('مانشستر سيتي', 0xFF6CABDD);
const _ars = Team('آرسنال', 0xFFEF0107);
const _liv = Team('ليفربول', 0xFFC8102E);
const _che = Team('تشيلسي', 0xFF034694);
const _bay = Team('بايرن ميونخ', 0xFFDC052D);
const _psg = Team('باريس سان جيرمان', 0xFF004170);
const _inter = Team('إنتر ميلان', 0xFF0068A8);
const _juv = Team('يوفنتوس', 0xFF444444);
const _ahl = Team('الأهلي', 0xFFD50000);
const _wyd = Team('الوداد', 0xFFE53935);
const _esp = Team('الترجي', 0xFFFFC107);
const _mam = Team('صنداونز', 0xFFFFEB3B);

DateTime _at(DateTime d, int h, int m) => DateTime(d.year, d.month, d.day, h, m);

List<League> mockLeagues(DateTime day) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final d = DateTime(day.year, day.month, day.day);
  final diff = d.difference(today).inDays;

  MatchStatus st(MatchStatus today_) =>
      diff < 0 ? MatchStatus.finished : (diff > 0 ? MatchStatus.scheduled : today_);

  FootballMatch m(String id, Team h, Team a, int hh, int mm, MatchStatus s,
      {int? hs, int? as_, int? min}) {
    final status = st(s);
    final played = status != MatchStatus.scheduled;
    return FootballMatch(
      id: '$id-${d.toIso8601String()}',
      home: h,
      away: a,
      homeScore: played ? (hs ?? 1) : null,
      awayScore: played ? (as_ ?? 0) : null,
      status: status,
      minute: status == MatchStatus.live ? min : null,
      kickoff: _at(d, hh, mm),
    );
  }

  return [
    League('دوري أبطال أوروبا', 'أوروبا', [
      m('1', _rm, _mci, 22, 0, MatchStatus.live, hs: 2, as_: 1, min: 67),
      m('2', _bay, _psg, 22, 0, MatchStatus.live, hs: 0, as_: 0, min: 34),
      m('3', _inter, _ars, 22, 0, MatchStatus.scheduled),
    ]),
    League('دوري أبطال إفريقيا', 'إفريقيا', [
      m('4', _ahl, _wyd, 20, 0, MatchStatus.live, hs: 1, as_: 1, min: 78),
      m('5', _esp, _mam, 21, 30, MatchStatus.scheduled),
    ]),
    League('الدوري الإنجليزي الممتاز', 'إنجلترا', [
      m('6', _liv, _che, 17, 30, MatchStatus.finished, hs: 3, as_: 1),
      m('7', _ars, _mci, 20, 0, MatchStatus.scheduled),
    ]),
    League('الدوري الإسباني', 'إسبانيا', [
      m('8', _bar, _rm, 21, 0, MatchStatus.scheduled),
    ]),
    League('الدوري الإيطالي', 'إيطاليا', [
      m('9', _juv, _inter, 19, 0, MatchStatus.finished, hs: 0, as_: 2),
    ]),
  ];
}
