import 'package:crypto_app/features/crypto/domain/entities/market_entity.dart';

abstract class MarketRepository {
  Future<MarketEntity> getMarket();
}
