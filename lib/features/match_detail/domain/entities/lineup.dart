import 'package:equatable/equatable.dart';

class LineupPlayer extends Equatable {
  const LineupPlayer({
    required this.id,
    required this.name,
    required this.shirtNumber,
    this.position,
    this.photoUrl,
  });

  final String id;
  final String name;
  final int shirtNumber;
  final String? position;
  final String? photoUrl;

  @override
  List<Object?> get props => [id, name, shirtNumber];
}

class TeamLineup extends Equatable {
  const TeamLineup({
    required this.teamId,
    required this.teamName,
    this.formation,
    this.startingXI = const [],
    this.substitutes = const [],
  });

  final String teamId;
  final String teamName;
  final String? formation;
  final List<LineupPlayer> startingXI;
  final List<LineupPlayer> substitutes;

  @override
  List<Object?> get props => [teamId, teamName, formation];
}

class MatchLineup extends Equatable {
  const MatchLineup({
    required this.matchId,
    required this.home,
    required this.away,
  });

  final String matchId;
  final TeamLineup home;
  final TeamLineup away;

  @override
  List<Object?> get props => [matchId];
}
