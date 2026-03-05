import 'package:hive/hive.dart';

part 'crop_model.g.dart';

@HiveType(typeId: 0)
class Crop extends HiveObject {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String nameHi;

  @HiveField(3)
  final String nameMr;

  @HiveField(4)
  final String scientificName;

  @HiveField(5)
  final String category;

  @HiveField(6)
  final String season;

  @HiveField(7)
  final int sowingMonth;

  @HiveField(8)
  final int harvestingMonth;

  @HiveField(9)
  final String duration;

  @HiveField(10)
  final String soilType;

  @HiveField(11)
  final String waterRequirement;

  @HiveField(12)
  final String temperature;

  @HiveField(13)
  final Map<String, String> fertilizers;

  @HiveField(14)
  final String spacing;

  @HiveField(15)
  final String yield;

  @HiveField(16)
  final List<String> diseases;

  @HiveField(17)
  final List<String> pests;

  @HiveField(18)
  final String description;

  @HiveField(19)
  final List<String> cultivationSteps;

  @HiveField(20)
  final String imagePath;

  Crop({
    required this.id,
    required this.name,
    required this.nameHi,
    required this.nameMr,
    required this.scientificName,
    required this.category,
    required this.season,
    required this.sowingMonth,
    required this.harvestingMonth,
    required this.duration,
    required this.soilType,
    required this.waterRequirement,
    required this.temperature,
    required this.fertilizers,
    required this.spacing,
    required this.yield,
    required this.diseases,
    required this.pests,
    required this.description,
    required this.cultivationSteps,
    required this.imagePath,
  });

  factory Crop.fromJson(Map<String, dynamic> json) {
    return Crop(
      id: json['id'],
      name: json['name'],
      nameHi: json['nameHi'],
      nameMr: json['nameMr'],
      scientificName: json['scientificName'],
      category: json['category'],
      season: json['season'],
      sowingMonth: json['sowingMonth'],
      harvestingMonth: json['harvestingMonth'],
      duration: json['duration'],
      soilType: json['soilType'],
      waterRequirement: json['waterRequirement'],
      temperature: json['temperature'],
      fertilizers: Map<String, String>.from(json['fertilizers']),
      spacing: json['spacing'],
      yield: json['yield'],
      diseases: List<String>.from(json['diseases']),
      pests: List<String>.from(json['pests']),
      description: json['description'],
      cultivationSteps: List<String>.from(json['cultivationSteps']),
      imagePath: json['imagePath'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'nameHi': nameHi,
      'nameMr': nameMr,
      'scientificName': scientificName,
      'category': category,
      'season': season,
      'sowingMonth': sowingMonth,
      'harvestingMonth': harvestingMonth,
      'duration': duration,
      'soilType': soilType,
      'waterRequirement': waterRequirement,
      'temperature': temperature,
      'fertilizers': fertilizers,
      'spacing': spacing,
      'yield': yield,
      'diseases': diseases,
      'pests': pests,
      'description': description,
      'cultivationSteps': cultivationSteps,
      'imagePath': imagePath,
    };
  }
}
