import 'package:crypto_app/features/crypto/data/models/market_modet.dart';
import 'package:dio/dio.dart';

abstract class MarketRemoteDataSource {
  Future<MarketModel> getMarketOverView();
}

class MarketRemoteDatasourceImpl implements MarketRemoteDataSource {
  final Dio dio;
  MarketRemoteDatasourceImpl(this.dio);

  @override
  Future<MarketModel> getMarketOverView() async {
    final response = await dio.get('/global');
    return MarketModel.fromJson(response.data);
  }
}
