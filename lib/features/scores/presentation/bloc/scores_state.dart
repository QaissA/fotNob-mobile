import 'package:equatable/equatable.dart';
import 'package:fotmob_clone/features/scores/domain/entities/league_group.dart';

sealed class ScoresState extends Equatable {
  const ScoresState();

  @override
  List<Object?> get props => [];
}

final class ScoresInitial extends ScoresState {
  const ScoresInitial();
}

final class ScoresLoading extends ScoresState {
  const ScoresLoading();
}

final class ScoresLoaded extends ScoresState {
  const ScoresLoaded({
    required this.groups,
    required this.selectedDate,
    this.favouritesOnly = false,
  });

  final List<LeagueGroup> groups;
  final DateTime selectedDate;
  final bool favouritesOnly;

  ScoresLoaded copyWith({
    List<LeagueGroup>? groups,
    DateTime? selectedDate,
    bool? favouritesOnly,
  }) {
    return ScoresLoaded(
      groups: groups ?? this.groups,
      selectedDate: selectedDate ?? this.selectedDate,
      favouritesOnly: favouritesOnly ?? this.favouritesOnly,
    );
  }

  @override
  List<Object?> get props => [groups, selectedDate, favouritesOnly];
}

final class ScoresError extends ScoresState {
  const ScoresError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
