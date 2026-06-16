import 'package:crypto_app/features/crypto/data/datasource/market_remote_datasource.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/market/market_event.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/market/market_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MarketBloc extends Bloc<MarketEvent, MarketState> {
  final MarketRemoteDataSource dataSource;

  MarketBloc(this.dataSource) : super(MarketLoading()) {
    on<LoadMarketEvent>((event, emit) async {
      emit(MarketLoading());

      try {
        final market = await dataSource.getMarketOverView();
        emit(MarketLoaded(market));
      } catch (e) {
        emit(MarketError(e.toString()));
      }
    });
  }
}
