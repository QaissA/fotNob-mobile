import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/leagues/domain/entities/competition.dart';

sealed class LeaguesState extends Equatable {
  const LeaguesState();

  @override
  List<Object?> get props => [];
}

final class LeaguesInitial extends LeaguesState {
  const LeaguesInitial();
}

final class LeaguesLoading extends LeaguesState {
  const LeaguesLoading();
}

final class LeaguesLoaded extends LeaguesState {
  const LeaguesLoaded(this.competitions);

  final List<Competition> competitions;

  @override
  List<Object?> get props => [competitions];
}

final class LeaguesError extends LeaguesState {
  const LeaguesError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
