class Advisory {
  final int id;
  final String title;
  final String titleHi;
  final String titleMr;
  final String category;
  final String content;
  final String contentHi;
  final String contentMr;
  final DateTime date;
  final bool isUrgent;
  final String region;

  Advisory({
    required this.id,
    required this.title,
    required this.titleHi,
    required this.titleMr,
    required this.category,
    required this.content,
    required this.contentHi,
    required this.contentMr,
    required this.date,
    required this.isUrgent,
    required this.region,
  });

  factory Advisory.fromJson(Map<String, dynamic> json) {
    return Advisory(
      id: json['id'],
      title: json['title'],
      titleHi: json['titleHi'],
      titleMr: json['titleMr'],
      category: json['category'],
      content: json['content'],
      contentHi: json['contentHi'],
      contentMr: json['contentMr'],
      date: DateTime.parse(json['date']),
      isUrgent: json['isUrgent'] ?? false,
      region: json['region'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'titleHi': titleHi,
      'titleMr': titleMr,
      'category': category,
      'content': content,
      'contentHi': contentHi,
      'contentMr': contentMr,
      'date': date.toIso8601String(),
      'isUrgent': isUrgent,
      'region': region,
    };
  }
}

class MarketPrice {
  final String commodity;
  final String commodityHi;
  final String commodityMr;
  final double minPrice;
  final double maxPrice;
  final double modalPrice;
  final String market;
  final String district;
  final DateTime date;
  final String unit;

  MarketPrice({
    required this.commodity,
    required this.commodityHi,
    required this.commodityMr,
    required this.minPrice,
    required this.maxPrice,
    required this.modalPrice,
    required this.market,
    required this.district,
    required this.date,
    required this.unit,
  });

  factory MarketPrice.fromJson(Map<String, dynamic> json) {
    return MarketPrice(
      commodity: json['commodity'],
      commodityHi: json['commodityHi'] ?? json['commodity'],
      commodityMr: json['commodityMr'] ?? json['commodity'],
      minPrice: (json['minPrice'] ?? 0).toDouble(),
      maxPrice: (json['maxPrice'] ?? 0).toDouble(),
      modalPrice: (json['modalPrice'] ?? 0).toDouble(),
      market: json['market'],
      district: json['district'],
      date: DateTime.parse(json['date']),
      unit: json['unit'] ?? 'Quintal',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'commodity': commodity,
      'commodityHi': commodityHi,
      'commodityMr': commodityMr,
      'minPrice': minPrice,
      'maxPrice': maxPrice,
      'modalPrice': modalPrice,
      'market': market,
      'district': district,
      'date': date.toIso8601String(),
      'unit': unit,
    };
  }
}
