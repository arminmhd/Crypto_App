import 'package:crypto_app/features/crypto/domain/entities/market_entity.dart';

class MarketModel extends MarketEntity {
  const MarketModel({
    required super.marketCap,
    required super.volume,
    required super.btcDominance,
    required super.marketChange24h,
  });

  factory MarketModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    return MarketModel(
      marketCap: (data['total_market_cap']['usd'] as num).toDouble(),

      volume: (data['total_volume']['usd'] as num).toDouble(),

      btcDominance: (data['market_cap_percentage']['btc'] as num).toDouble(),

      marketChange24h: (data['market_cap_change_percentage_24h_usd'] as num)
          .toDouble(),
    );
  }
}
