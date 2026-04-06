import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';
import 'package:fotmob_clone/features/team/domain/entities/team.dart';

sealed class TeamState extends Equatable {
  const TeamState();

  @override
  List<Object?> get props => [];
}

final class TeamInitial extends TeamState {
  const TeamInitial();
}

final class TeamLoading extends TeamState {
  const TeamLoading();
}

final class TeamLoaded extends TeamState {
  const TeamLoaded({required this.team, this.matches = const []});

  final Team team;
  final List<Match> matches;

  @override
  List<Object?> get props => [team, matches];
}

final class TeamError extends TeamState {
  const TeamError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
