class Weather {
  final String location;
  final double temperature;
  final String condition;
  final double humidity;
  final double windSpeed;
  final int rainfall;
  final DateTime date;
  final String icon;

  Weather({
    required this.location,
    required this.temperature,
    required this.condition,
    required this.humidity,
    required this.windSpeed,
    required this.rainfall,
    required this.date,
    required this.icon,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      location: json['location'] ?? 'Unknown',
      temperature: (json['temperature'] ?? 0).toDouble(),
      condition: json['condition'] ?? 'Clear',
      humidity: (json['humidity'] ?? 0).toDouble(),
      windSpeed: (json['windSpeed'] ?? 0).toDouble(),
      rainfall: json['rainfall'] ?? 0,
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
      icon: json['icon'] ?? '01d',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'location': location,
      'temperature': temperature,
      'condition': condition,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'rainfall': rainfall,
      'date': date.toIso8601String(),
      'icon': icon,
    };
  }
}
