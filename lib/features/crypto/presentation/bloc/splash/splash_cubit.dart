import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_event.dart';
import '../market/market_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../market/market_bloc.dart';

import 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final CoinBloc coinBloc;
  final MarketBloc marketBloc;

  SplashCubit({required this.coinBloc, required this.marketBloc})
    : super(SplashInitial());

  Future<void> start() async {
    try {
      emit(SplashLoading());

      coinBloc.add(LoadCoinEvent());
      marketBloc.add(LoadMarketEvent());

      await Future.delayed(const Duration(seconds: 1));

      emit(SplashDone());
    } catch (e) {
      emit(SplashError(e.toString()));
    }
  }
}
