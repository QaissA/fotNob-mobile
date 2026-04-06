import 'package:equatable/equatable.dart';

class SquadMember extends Equatable {
  const SquadMember({
    required this.id,
    required this.name,
    this.position,
    this.nationality,
    this.photoUrl,
    this.shirtNumber,
    this.dateOfBirth,
  });

  final String id;
  final String name;
  final String? position;
  final String? nationality;
  final String? photoUrl;
  final int? shirtNumber;
  final String? dateOfBirth;

  @override
  List<Object?> get props => [id, name, position, shirtNumber];
}

class Coach extends Equatable {
  const Coach({
    required this.id,
    required this.name,
    this.nationality,
    this.photoUrl,
  });

  final String id;
  final String name;
  final String? nationality;
  final String? photoUrl;

  @override
  List<Object?> get props => [id, name];
}

class Team extends Equatable {
  const Team({
    required this.id,
    required this.name,
    required this.shortName,
    this.crest,
    this.country,
    this.venue,
    this.founded,
    this.squad = const [],
    this.coach,
  });

  final String id;
  final String name;
  final String shortName;
  final String? crest;
  final String? country;
  final String? venue;
  final int? founded;
  final List<SquadMember> squad;
  final Coach? coach;

  @override
  List<Object?> get props => [id, name, shortName, crest, squad];
}
