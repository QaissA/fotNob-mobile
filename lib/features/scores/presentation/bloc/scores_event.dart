import 'package:equatable/equatable.dart';

sealed class ScoresEvent extends Equatable {
  const ScoresEvent();

  @override
  List<Object?> get props => [];
}

final class LoadMatchesByDate extends ScoresEvent {
  const LoadMatchesByDate(this.date);

  final DateTime date;

  @override
  List<Object?> get props => [date];
}

final class RefreshScores extends ScoresEvent {
  const RefreshScores();
}

final class ToggleFavouritesOnly extends ScoresEvent {
  const ToggleFavouritesOnly();
}

final class LiveMatchEventReceived extends ScoresEvent {
  const LiveMatchEventReceived(this.event);

  final Map<String, dynamic> event;

  @override
  List<Object?> get props => [event];
}
