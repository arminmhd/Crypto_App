import 'package:crypto_app/core/enum/time_frame.dart';
import 'package:crypto_app/features/crypto/domain/usecases/get_coin_chart_usecases.dart';
import 'package:crypto_app/features/crypto/domain/usecases/get_coin_details_usecase.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coindetail/detail_event.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coindetail/detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final GetCoinChartUseCase getCoinChartUseCase;
  final GetCoinDetailUseCase getCoinDetailUseCase;

  DetailBloc(this.getCoinChartUseCase, this.getCoinDetailUseCase)
    : super(DetailState.initial()) {
    on<LoadCoinChart>(_onLoadCoinChart);
    on<ChangeTimeFrame>(_onChangeTimeFrame);
    on<LoadCoinDetail>(_onLoadCoinDetail);
    on<ToggleAboutExpansion>(_onToggleAboutExpansion);
  }

  Future<void> _onLoadCoinChart(
    LoadCoinChart event,
    Emitter<DetailState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null, coinId: event.coinId));

    try {
      final data = await getCoinChartUseCase(
        coinId: event.coinId,
        timeFrame: event.timeFrame,
      );

      final newCache = Map<TimeFrame, List<double>>.from(state.cache);
      newCache[event.timeFrame] = data;

      emit(
        state.copyWith(
          isLoading: false,
          prices: data,
          selectedTimeFrame: event.timeFrame,
          cache: newCache,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onChangeTimeFrame(
    ChangeTimeFrame event,
    Emitter<DetailState> emit,
  ) async {
    final cached = state.cache[event.timeFrame];

    if (cached != null) {
      emit(state.copyWith(selectedTimeFrame: event.timeFrame, prices: cached));
      return;
    }

    if (state.coinId == null) return;

    add(LoadCoinChart(coinId: state.coinId!, timeFrame: event.timeFrame));
  }

  Future<void> _onLoadCoinDetail(
    LoadCoinDetail event,
    Emitter<DetailState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final detail = await getCoinDetailUseCase(event.coinId);

      emit(
        state.copyWith(
          isLoading: false,
          coinDetail: detail,
          coinId: event.coinId,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void _onToggleAboutExpansion(
    ToggleAboutExpansion event,
    Emitter<DetailState> emit,
  ) {
    emit(state.copyWith(isAboutExpanded: !state.isAboutExpanded));
  }
}
