import 'package:crypto_app/features/crypto/domain/repositories/coin_detail_repository.dart';

import '../entities/coin_detail_entity.dart';

class GetCoinDetailUseCase {
  final CoinDetailRepository repo;

  GetCoinDetailUseCase(this.repo);

  Future<CoinDetailEntity> call(String id) {
    return repo.getCoinDetail(id);
  }
}
