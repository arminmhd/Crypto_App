import 'package:crypto_app/core/network/dio_client.dart';
import 'package:crypto_app/features/crypto/data/datasource/coin_detail_remote_datasource.dart';
import 'package:crypto_app/features/crypto/data/datasource/coin_remote_datasource.dart';
import 'package:crypto_app/features/crypto/data/datasource/market_remote_datasource.dart';
import 'package:crypto_app/features/crypto/data/datasource/recent_search_datasource.dart';
import 'package:crypto_app/features/crypto/data/repositories/coin_detail_repository.dart';
import 'package:crypto_app/features/crypto/data/repositories/coin_repository_impl.dart';
import 'package:crypto_app/features/crypto/data/repositories/market_repository_impl.dart';
import 'package:crypto_app/features/crypto/data/repositories/recent_search_repositoryimpl.dart';
import 'package:crypto_app/features/crypto/domain/repositories/coin_detail_repository.dart';
import 'package:crypto_app/features/crypto/domain/repositories/coin_repository.dart';
import 'package:crypto_app/features/crypto/domain/repositories/market_repository.dart';
import 'package:crypto_app/features/crypto/domain/repositories/recent_search_repository.dart';
import 'package:crypto_app/features/crypto/domain/usecases/get_coin_chart_usecases.dart';
import 'package:crypto_app/features/crypto/domain/usecases/get_coin_details_usecase.dart';
import 'package:crypto_app/features/crypto/domain/usecases/get_coin_usecase.dart';
import 'package:crypto_app/features/crypto/domain/usecases/get_market_usecase.dart';
import 'package:crypto_app/features/crypto/domain/usecases/get_top_coins_usecase.dart';
import 'package:crypto_app/features/crypto/domain/usecases/recent_search_usecase.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coindetail/detail_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/market/market_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/search/search_bloc.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> init() async {
  final pref = await SharedPreferences.getInstance();
  // Dio
  sl.registerLazySingleton<Dio>(() => DioClient.instance);

  //sharedPref
  sl.registerLazySingleton(() => pref);
  // DataSource
  sl.registerLazySingleton<CoinRemoteDataSource>(
    () => CoinRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<CoinDetailRemoteDataSource>(
    () => CoinDetailRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<MarketRemoteDataSource>(
    () => MarketRemoteDatasourceImpl(sl()),
  );
  sl.registerLazySingleton(() => RecentSearchLocalDataSource());

  // Repository
  sl.registerLazySingleton<CoinRepository>(() => CoinRepositoryImpl(sl()));
  sl.registerLazySingleton<CoinDetailRepository>(
    () => CoinDetailRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<RecentSearchRepository>(
    () => RecentSearchRepositoryImpl(sl()),
  );

  sl.registerLazySingleton<MarketRepository>(() => MarketRepositoryImpl(sl()));

  // UseCases
  sl.registerLazySingleton(() => GetCoinUseCase(sl()));
  sl.registerLazySingleton(() => GetMarketUseCase(sl()));
  sl.registerLazySingleton(() => GetCoinDetailUseCase(sl()));
  sl.registerLazySingleton(() => GetCoinChartUseCase(sl()));
  sl.registerLazySingleton(() => GetTopCoinsUseCase(sl()));
  sl.registerLazySingleton(() => GetRecentSearches(sl()));
  sl.registerLazySingleton(() => AddRecentSearch(sl()));
  // Blocs 👇 IMPORTANT
  sl.registerFactory(() => CoinBloc(sl()));
  sl.registerFactory(() => MarketBloc(sl()));
  sl.registerFactory(() => DetailBloc(sl(), sl()));
  sl.registerFactory(() => SearchBloc(sl()));
}
