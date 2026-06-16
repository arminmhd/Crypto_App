import 'package:crypto_app/features/crypto/data/datasource/coin_detail_remote_datasource.dart';
import 'package:crypto_app/features/crypto/domain/repositories/coin_detail_repository.dart';

import '../../domain/entities/coin_detail_entity.dart';

class CoinDetailRepositoryImpl implements CoinDetailRepository {
  final CoinDetailRemoteDataSource remote;

  CoinDetailRepositoryImpl(this.remote);

  @override
  Future<CoinDetailEntity> getCoinDetail(String id) {
    return remote.getCoinDetail(id);
  }
}
