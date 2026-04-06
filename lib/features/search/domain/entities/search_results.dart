import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/leagues/domain/entities/competition.dart';
import 'package:fotmob_clone/features/player/domain/entities/person.dart';
import 'package:fotmob_clone/features/team/domain/entities/team.dart';

class SearchResults extends Equatable {
  const SearchResults({
    this.players = const [],
    this.teams = const [],
    this.leagues = const [],
  });

  final List<Person> players;
  final List<Team> teams;
  final List<Competition> leagues;

  bool get isEmpty => players.isEmpty && teams.isEmpty && leagues.isEmpty;

  @override
  List<Object?> get props => [players, teams, leagues];
}
