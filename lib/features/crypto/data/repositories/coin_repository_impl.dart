import 'package:crypto_app/core/enum/time_frame.dart';
import 'package:crypto_app/features/crypto/data/datasource/coin_remote_datasource.dart';

import '../../domain/entities/coin_entity.dart';
import '../../domain/repositories/coin_repository.dart';

class CoinRepositoryImpl implements CoinRepository {
  final CoinRemoteDataSource remote;

  CoinRepositoryImpl(this.remote);

  @override
  Future<List<CoinEntity>> getCoins({required int page}) async {
    final models = await remote.getCoins(page: page);
    return models;
  }

  @override
  Future<List<CoinEntity>> getTopCoins() async {
    final models = await remote.getTopCoins();
    return models;
  }

  @override
  Future<List<double>> getCoinChart({
    required String coinId,
    required TimeFrame timeFrame,
  }) {
    return remote.getCoinChart(coinId: coinId, timeFrame: timeFrame);
  }
}
