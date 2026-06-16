import 'package:crypto_app/features/crypto/data/datasource/market_remote_datasource.dart';
import 'package:crypto_app/features/crypto/domain/entities/market_entity.dart';
import 'package:crypto_app/features/crypto/domain/repositories/market_repository.dart';

class MarketRepositoryImpl implements MarketRepository {
  final MarketRemoteDataSource remote;

  MarketRepositoryImpl(this.remote);

  @override
  Future<MarketEntity> getMarket() {
    return remote.getMarketOverView();
  }
}
