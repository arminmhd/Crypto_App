import 'package:crypto_app/core/enum/time_frame.dart';
import 'package:crypto_app/core/extension/time_frame_extention.dart';
import 'package:crypto_app/features/crypto/data/models/coin_model.dart';
import 'package:dio/dio.dart';

abstract class CoinRemoteDataSource {
  Future<List<CoinModel>> getCoins({required int page});
  Future<List<double>> getCoinChart({
    required String coinId,
    required TimeFrame timeFrame,
  });
  Future<List<CoinModel>> getTopCoins();
}

class CoinRemoteDataSourceImpl implements CoinRemoteDataSource {
  final Dio dio;

  CoinRemoteDataSourceImpl(this.dio);

  @override
  Future<List<CoinModel>> getCoins({required int page}) async {
    const int maxRetries = 3;
    int attempt = 0;

    while (true) {
      try {
        final response = await dio.get(
          '/coins/markets',
          queryParameters: {
            'vs_currency': 'usd',
            'order': 'market_cap_desc',

            'per_page': 20,
            'page': page,

            'sparkline': true,
            'price_change_percentage': '24h',
          },
        );

        final data = response.data;

        if (data is! List) {
          throw Exception('Invalid response format');
        }

        return data.map((e) => CoinModel.fromJson(e)).toList();
      } on DioException catch (e) {
        attempt++;
        final status = e.response?.statusCode;

        // Retry on 429 with exponential backoff, respecting Retry-After header if provided
        if (status == 429 && attempt <= maxRetries) {
          final retryAfterHeader = e.response?.headers.value('Retry-After');
          int waitSeconds = 1 << (attempt - 1); // 1, 2, 4
          if (retryAfterHeader != null) {
            final parsed = int.tryParse(retryAfterHeader);
            if (parsed != null) waitSeconds = parsed;
          }

          await Future.delayed(Duration(seconds: waitSeconds));
          continue; // retry
        }

        throw Exception(_handleDioError(e));
      }
    }
  }

  @override
  Future<List<double>> getCoinChart({
    required String coinId,
    required TimeFrame timeFrame,
  }) async {
    final response = await dio.get(
      '/coins/$coinId/market_chart',
      queryParameters: {'vs_currency': 'usd', 'days': timeFrame.days},
    );

    final prices = response.data['prices'] as List;

    return prices.map((e) => (e[1] as num).toDouble()).toList();
  }

  @override
  Future<List<CoinModel>> getTopCoins() async {
    final response = await dio.get(
      '/coins/markets',
      queryParameters: {
        'vs_currency': 'usd',
        'order': 'market_cap_desc',
        'per_page': 10,
        'page': 1,
        'sparkline': false,
        'price_change_percentage': '24h',
      },
    );

    final data = response.data as List;

    return data.map((e) => CoinModel.fromJson(e)).toList();
  }

  // 🔥 better error messages
  String _handleDioError(DioException e) {
    if (e.response != null) {
      return 'API Error: ${e.response?.statusCode} - ${e.response?.data}';
    }
    return 'Network Error: ${e.message}';
  }
}
