import 'package:crypto_app/features/crypto/domain/entities/coin_entity.dart';

class CoinModel extends CoinEntity {
  const CoinModel({
    required super.id,
    required super.name,
    required super.symbol,
    required super.image,
    required super.currentPrice,
    required super.priceChangePercentage24h,
    required super.sparkline,
    required super.marketCap,
    required super.totalVolume,
    required super.circulatingSupply,
    required super.ath,
    required super.marketCapRank,
    required super.description,
  });

  factory CoinModel.fromJson(Map<String, dynamic> json) {
    return CoinModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      symbol: json['symbol'] ?? '',
      image: json['image'] ?? '',
      description: json['description']?['en'] ?? '',
      currentPrice: (json['current_price'] as num? ?? 0).toDouble(),

      priceChangePercentage24h:
          (json['price_change_percentage_24h'] as num?)?.toDouble() ?? 0,

      marketCap: (json['market_cap'] as num? ?? 0).toDouble(),

      totalVolume: (json['total_volume'] as num? ?? 0).toDouble(),

      circulatingSupply: (json['circulating_supply'] as num? ?? 0).toDouble(),

      ath: (json['ath'] as num? ?? 0).toDouble(),

      marketCapRank: (json['market_cap_rank'] as num? ?? 0).toInt(),

      sparkline: ((json['sparkline_in_7d']?['price'] ?? []) as List)
          .map((e) => (e as num).toDouble())
          .toList(),
    );
  }
}
