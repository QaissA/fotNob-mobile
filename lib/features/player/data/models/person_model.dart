import 'package:fotmob_clone/features/player/domain/entities/person.dart';

class PersonModel extends Person {
  const PersonModel({
    required super.id,
    required super.name,
    super.firstName,
    super.lastName,
    super.position,
    super.nationality,
    super.photoUrl,
    super.shirtNumber,
    super.dateOfBirth,
    super.currentTeamId,
    super.currentTeamName,
    super.currentTeamCrest,
  });

  factory PersonModel.fromJson(Map<String, dynamic> json) {
    final team = json['currentTeam'] as Map<String, dynamic>?;
    return PersonModel(
      id: json['id'] as String,
      name: json['name'] as String,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      position: json['position'] as String?,
      nationality: json['nationality'] as String?,
      photoUrl: json['photo'] as String? ?? json['photoUrl'] as String?,
      shirtNumber: json['shirtNumber'] as int?,
      dateOfBirth: json['dateOfBirth'] as String?,
      currentTeamId: team?['id'] as String?,
      currentTeamName: team?['name'] as String?,
      currentTeamCrest: team?['crest'] as String? ?? team?['logoUrl'] as String?,
    );
  }
}
