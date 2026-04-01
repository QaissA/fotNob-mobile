import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

class LeagueGroup extends Equatable {
  const LeagueGroup({
    required this.leagueId,
    required this.leagueName,
    required this.matches,
    this.logoUrl,
  });

  final String leagueId;
  final String leagueName;
  final String? logoUrl;
  final List<Match> matches;

  @override
  List<Object?> get props => [leagueId, leagueName, logoUrl, matches];
}
