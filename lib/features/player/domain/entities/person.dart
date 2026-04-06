import 'package:equatable/equatable.dart';

class Person extends Equatable {
  const Person({
    required this.id,
    required this.name,
    this.firstName,
    this.lastName,
    this.position,
    this.nationality,
    this.photoUrl,
    this.shirtNumber,
    this.dateOfBirth,
    this.currentTeamId,
    this.currentTeamName,
    this.currentTeamCrest,
  });

  final String id;
  final String name;
  final String? firstName;
  final String? lastName;
  final String? position;
  final String? nationality;
  final String? photoUrl;
  final int? shirtNumber;
  final String? dateOfBirth;
  final String? currentTeamId;
  final String? currentTeamName;
  final String? currentTeamCrest;

  @override
  List<Object?> get props => [id, name, position, nationality];
}
