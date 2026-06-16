import '../entities/coin_entity.dart';
import '../repositories/coin_repository.dart';

class GetCoinUseCase {
  final CoinRepository repository;

  GetCoinUseCase(this.repository);

  Future<List<CoinEntity>> call({required int page}) {
    return repository.getCoins(page: page);
  }
}
