import '../../../../core/enum/time_frame.dart';
import '../repositories/coin_repository.dart';

class GetCoinChartUseCase {
  final CoinRepository repository;

  GetCoinChartUseCase(this.repository);

  Future<List<double>> call({
    required String coinId,
    required TimeFrame timeFrame,
  }) {
    return repository.getCoinChart(coinId: coinId, timeFrame: timeFrame);
  }
}
