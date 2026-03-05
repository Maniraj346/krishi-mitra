import 'package:hive/hive.dart';

part 'disease_model.g.dart';

@HiveType(typeId: 1)
class Disease extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String nameHi;

  @HiveField(3)
  final String nameMr;

  @HiveField(4)
  final List<String> affectedCrops;

  @HiveField(5)
  final List<String> symptoms;

  @HiveField(6)
  final String cause;

  @HiveField(7)
  final List<String> treatment;

  @HiveField(8)
  final List<String> prevention;

  @HiveField(9)
  final String imagePath;

  @HiveField(10)
  final String severity;

  Disease({
    required this.id,
    required this.name,
    required this.nameHi,
    required this.nameMr,
    required this.affectedCrops,
    required this.symptoms,
    required this.cause,
    required this.treatment,
    required this.prevention,
    required this.imagePath,
    required this.severity,
  });

  factory Disease.fromJson(Map<String, dynamic> json) {
    return Disease(
      id: json['id'],
      name: json['name'],
      nameHi: json['nameHi'],
      nameMr: json['nameMr'],
      affectedCrops: List<String>.from(json['affectedCrops']),
      symptoms: List<String>.from(json['symptoms']),
      cause: json['cause'],
      treatment: List<String>.from(json['treatment']),
      prevention: List<String>.from(json['prevention']),
      imagePath: json['imagePath'],
      severity: json['severity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'nameHi': nameHi,
      'nameMr': nameMr,
      'affectedCrops': affectedCrops,
      'symptoms': symptoms,
      'cause': cause,
      'treatment': treatment,
      'prevention': prevention,
      'imagePath': imagePath,
      'severity': severity,
    };
  }
}
