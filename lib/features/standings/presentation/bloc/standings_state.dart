import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/standings/domain/entities/standing_entry.dart';

sealed class StandingsState extends Equatable {
  const StandingsState();
  @override
  List<Object?> get props => [];
}

final class StandingsInitial extends StandingsState {
  const StandingsInitial();
}

final class StandingsLoading extends StandingsState {
  const StandingsLoading();
}

final class StandingsLoaded extends StandingsState {
  const StandingsLoaded(this.entries);
  final List<StandingEntry> entries;
  @override
  List<Object?> get props => [entries];
}

final class StandingsError extends StandingsState {
  const StandingsError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
