import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/player/domain/entities/person.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

sealed class PlayerState extends Equatable {
  const PlayerState();

  @override
  List<Object?> get props => [];
}

final class PlayerInitial extends PlayerState {
  const PlayerInitial();
}

final class PlayerLoading extends PlayerState {
  const PlayerLoading();
}

final class PlayerLoaded extends PlayerState {
  const PlayerLoaded({required this.person, this.matches = const []});

  final Person person;
  final List<Match> matches;

  @override
  List<Object?> get props => [person, matches];
}

final class PlayerError extends PlayerState {
  const PlayerError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
