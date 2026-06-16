import 'package:crypto_app/core/enum/time_frame.dart';

import '../entities/coin_entity.dart';

abstract class CoinRepository {
  Future<List<CoinEntity>> getCoins({required int page});
  Future<List<double>> getCoinChart({
    required String coinId,
    required TimeFrame timeFrame,
  });
  Future<List<CoinEntity>> getTopCoins();
}
