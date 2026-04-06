import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/lineup.dart';
import 'package:fotmob_clone/features/match_detail/domain/entities/match_detail.dart';
import 'package:fotmob_clone/features/scores/domain/entities/match.dart';

sealed class MatchDetailState extends Equatable {
  const MatchDetailState();

  @override
  List<Object?> get props => [];
}

final class MatchDetailInitial extends MatchDetailState {
  const MatchDetailInitial();
}

final class MatchDetailLoading extends MatchDetailState {
  const MatchDetailLoading();
}

final class MatchDetailLoaded extends MatchDetailState {
  const MatchDetailLoaded({
    required this.match,
    required this.events,
    this.stats,
    this.lineup,
  });

  final Match match;
  final List<MatchEvent> events;
  final MatchStats? stats;
  final MatchLineup? lineup;

  @override
  List<Object?> get props => [match, events, stats, lineup];
}

final class MatchDetailError extends MatchDetailState {
  const MatchDetailError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
