import 'package:fotmob_clone/features/team/domain/entities/team.dart';

// Re-export for convenience within this feature
export 'package:fotmob_clone/features/scores/data/models/match_model.dart'
    show MatchModel;

class SquadMemberModel extends SquadMember {
  const SquadMemberModel({
    required super.id,
    required super.name,
    super.position,
    super.nationality,
    super.photoUrl,
    super.shirtNumber,
    super.dateOfBirth,
  });

  factory SquadMemberModel.fromJson(Map<String, dynamic> json) {
    return SquadMemberModel(
      id: json['id'] as String,
      name: json['name'] as String,
      position: json['position'] as String?,
      nationality: json['nationality'] as String?,
      photoUrl: json['photo'] as String? ?? json['photoUrl'] as String?,
      shirtNumber: json['shirtNumber'] as int?,
      dateOfBirth: json['dateOfBirth'] as String?,
    );
  }
}

class CoachModel extends Coach {
  const CoachModel({
    required super.id,
    required super.name,
    super.nationality,
    super.photoUrl,
  });

  factory CoachModel.fromJson(Map<String, dynamic> json) {
    return CoachModel(
      id: json['id'] as String,
      name: json['name'] as String,
      nationality: json['nationality'] as String?,
      photoUrl: json['photo'] as String? ?? json['photoUrl'] as String?,
    );
  }
}

class TeamModel extends Team {
  const TeamModel({
    required super.id,
    required super.name,
    required super.shortName,
    super.crest,
    super.country,
    super.venue,
    super.founded,
    super.squad,
    super.coach,
  });

  factory TeamModel.fromJson(Map<String, dynamic> json) {
    final rawSquad = json['squad'] as List<dynamic>? ?? [];
    final coach = json['coach'] != null
        ? CoachModel.fromJson(json['coach'] as Map<String, dynamic>)
        : null;

    return TeamModel(
      id: json['id'] as String,
      name: json['name'] as String,
      shortName: (json['shortName'] as String?) ??
          (json['tla'] as String?) ??
          (json['name'] as String),
      crest: json['crest'] as String? ?? json['logoUrl'] as String?,
      country: json['area'] != null
          ? (json['area'] as Map<String, dynamic>)['name'] as String?
          : json['country'] as String?,
      venue: json['venue'] as String?,
      founded: json['founded'] as int?,
      squad: rawSquad
          .map((e) => SquadMemberModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      coach: coach,
    );
  }
}
