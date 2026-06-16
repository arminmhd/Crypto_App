import '../../domain/entities/coin_detail_entity.dart';

class CoinDetailModel extends CoinDetailEntity {
  const CoinDetailModel({
    required super.id,
    required super.name,
    required super.description,
    required super.website,
    required super.twitter,
  });

  factory CoinDetailModel.fromJson(Map<String, dynamic> json) {
    return CoinDetailModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',

      description: json['description']?['en'] ?? '',

      website:
          (json['links']?['homepage'] as List?)?.firstWhere(
            (e) => e != null && e.toString().isNotEmpty,
            orElse: () => '',
          ) ??
          '',

      twitter: json['links']?['twitter_screen_name'] ?? '',
    );
  }
}
