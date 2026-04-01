import 'package:equatable/equatable.dart';

sealed class MatchDetailEvent extends Equatable {
  const MatchDetailEvent();

  @override
  List<Object?> get props => [];
}

final class LoadMatchDetail extends MatchDetailEvent {
  const LoadMatchDetail(this.matchId);

  final String matchId;

  @override
  List<Object?> get props => [matchId];
}

final class RefreshMatchDetail extends MatchDetailEvent {
  const RefreshMatchDetail();
}
