import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 2)
class User extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String phone;

  @HiveField(3)
  final String? email;

  @HiveField(4)
  final String village;

  @HiveField(5)
  final String district;

  @HiveField(6)
  final String state;

  @HiveField(7)
  final String preferredLanguage;

  @HiveField(8)
  final double? latitude;

  @HiveField(9)
  final double? longitude;

  @HiveField(10)
  final List<String> crops;

  @HiveField(11)
  final DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.phone,
    this.email,
    required this.village,
    required this.district,
    required this.state,
    required this.preferredLanguage,
    this.latitude,
    this.longitude,
    required this.crops,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      email: json['email'],
      village: json['village'],
      district: json['district'],
      state: json['state'],
      preferredLanguage: json['preferredLanguage'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      crops: List<String>.from(json['crops'] ?? []),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'village': village,
      'district': district,
      'state': state,
      'preferredLanguage': preferredLanguage,
      'latitude': latitude,
      'longitude': longitude,
      'crops': crops,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
