import 'package:dio/dio.dart';
import '../models/coin_detail_model.dart';

abstract class CoinDetailRemoteDataSource {
  Future<CoinDetailModel> getCoinDetail(String id);
}

class CoinDetailRemoteDataSourceImpl implements CoinDetailRemoteDataSource {
  final Dio dio;

  CoinDetailRemoteDataSourceImpl(this.dio);

  @override
  Future<CoinDetailModel> getCoinDetail(String id) async {
    final response = await dio.get('/coins/$id');

    return CoinDetailModel.fromJson(response.data);
  }
}
