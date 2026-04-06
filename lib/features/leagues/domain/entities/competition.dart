import 'package:equatable/equatable.dart';

class Competition extends Equatable {
  const Competition({
    required this.code,
    required this.name,
    required this.country,
    this.logoUrl,
  });

  final String code;
  final String name;
  final String country;
  final String? logoUrl;

  @override
  List<Object?> get props => [code, name, country];
}
