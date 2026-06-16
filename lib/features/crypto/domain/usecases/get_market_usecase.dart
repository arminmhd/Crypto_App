import 'package:crypto_app/features/crypto/domain/entities/market_entity.dart';
import 'package:crypto_app/features/crypto/domain/repositories/market_repository.dart';

class GetMarketUseCase {
  final MarketRepository repo;

  GetMarketUseCase(this.repo);

  Future<MarketEntity> call() {
    return repo.getMarket();
  }
}
