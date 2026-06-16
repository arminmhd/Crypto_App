import '../entities/coin_entity.dart';
import '../repositories/coin_repository.dart';

class GetTopCoinsUseCase {
  final CoinRepository repository;

  GetTopCoinsUseCase(this.repository);

  Future<List<CoinEntity>> call() {
    return repository.getTopCoins();
  }
}
