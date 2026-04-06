import 'package:fotmob_clone/features/leagues/domain/entities/competition.dart';

class CompetitionModel extends Competition {
  const CompetitionModel({
    required super.code,
    required super.name,
    required super.country,
    super.logoUrl,
  });

  factory CompetitionModel.fromJson(Map<String, dynamic> json) {
    final area = json['area'] as Map<String, dynamic>?;
    return CompetitionModel(
      code: (json['code'] as String?) ?? (json['id'] as String? ?? ''),
      name: json['name'] as String,
      country: area != null
          ? (area['name'] as String? ?? '')
          : (json['country'] as String? ?? ''),
      logoUrl: json['emblem'] as String? ??
          json['logoUrl'] as String? ??
          json['logo'] as String?,
    );
  }
}
