import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';

sealed class LeagueMatchesState extends Equatable {
  const LeagueMatchesState();
  @override
  List<Object?> get props => [];
}

final class LeagueMatchesInitial extends LeagueMatchesState {
  const LeagueMatchesInitial();
}

final class LeagueMatchesLoading extends LeagueMatchesState {
  const LeagueMatchesLoading();
}

final class LeagueMatchesLoaded extends LeagueMatchesState {
  const LeagueMatchesLoaded(this.groups);
  final List<LeagueGroup> groups;
  @override
  List<Object?> get props => [groups];
}

final class LeagueMatchesError extends LeagueMatchesState {
  const LeagueMatchesError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
