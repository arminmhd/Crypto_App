import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/coin_entity.dart';
import '../../../domain/entities/coin_enum.dart';
import '../../../domain/usecases/get_coin_usecase.dart';
import 'coin_event.dart';
import 'coin_state.dart';

class CoinBloc extends Bloc<CoinEvent, CoinState> {
  final GetCoinUseCase getCoinUseCase;

  int page = 1;
  bool _isFetching = false;
  CoinEnum currentFilter = CoinEnum.all;

  CoinBloc(this.getCoinUseCase) : super(CoinInitial()) {
    on<LoadCoinEvent>(_loadInitial);
    on<LoadMoreCoinEvent>(_loadMore);
    on<ChangeFilterEvent>(_changeFilter);
    on<SearchCoinEvent>(_onSearch);
  }

  // =========================
  // LOAD INITIAL
  // =========================
  Future<void> _loadInitial(
    LoadCoinEvent event,
    Emitter<CoinState> emit,
  ) async {
    try {
      emit(CoinLoading());

      page = 1;

      final coins = await getCoinUseCase(page: page);

      final filtered = _applyFilter(coins, currentFilter);

      emit(
        CoinLoaded(
          coins: coins,
          filteredCoins: filtered,
          visibleCoins: filtered,
          page: page,
          hasMore: coins.length == 20,
          isLoadingMore: false,
          filter: currentFilter,
          searchQuery: '',
        ),
      );
    } catch (e) {
      emit(CoinError(e.toString()));
    }
  }

  // =========================
  // LOAD MORE (PAGINATION)
  // =========================
  Future<void> _loadMore(
    LoadMoreCoinEvent event,
    Emitter<CoinState> emit,
  ) async {
    final currentState = state;

    if (currentState is! CoinLoaded) return;
    if (_isFetching) return;
    if (!currentState.hasMore) return;

    try {
      _isFetching = true;

      emit(currentState.copyWith(isLoadingMore: true));

      final nextPage = currentState.page + 1;

      final newCoins = await getCoinUseCase(page: nextPage);

      final allCoins = [...currentState.coins, ...newCoins];

      final filtered = _applyFilter(allCoins, currentState.filter);
      final searched = _applySearch(filtered, currentState.searchQuery);

      emit(
        currentState.copyWith(
          coins: allCoins,
          visibleCoins: searched,
          page: nextPage,
          hasMore: newCoins.isNotEmpty,
          isLoadingMore: false,
        ),
      );
    } catch (e) {
      emit(CoinError(e.toString()));
    } finally {
      _isFetching = false;
    }
  }

  // =========================
  // FILTER
  // =========================
  Future<void> _changeFilter(
    ChangeFilterEvent event,
    Emitter<CoinState> emit,
  ) async {
    final currentState = state;

    if (currentState is! CoinLoaded) return;

    currentFilter = event.filter;
    page = 1;

    emit(CoinLoading());

    try {
      final coins = await getCoinUseCase(page: page);

      final filtered = _applyFilter(coins, currentFilter);
      final searched = _applySearch(filtered, currentState.searchQuery);

      emit(
        CoinLoaded(
          coins: coins,
          filteredCoins: filtered,
          visibleCoins: searched,
          page: page,
          hasMore: coins.length == 20,
          isLoadingMore: false,
          filter: currentFilter,
          searchQuery: currentState.searchQuery,
        ),
      );
    } catch (e) {
      emit(CoinError(e.toString()));
    }
  }

  // =========================
  // SEARCH
  // =========================
  void _onSearch(SearchCoinEvent event, Emitter<CoinState> emit) {
    final stateNow = state;

    if (stateNow is! CoinLoaded) return;

    final query = event.query.toLowerCase().trim();

    final filtered = _applyFilter(stateNow.coins, stateNow.filter);
    final searched = _applySearch(filtered, query);

    emit(stateNow.copyWith(searchQuery: query, visibleCoins: searched));
  }

  // =========================
  // FILTER LOGIC
  // =========================
  List<CoinEntity> _applyFilter(List<CoinEntity> coins, CoinEnum filter) {
    switch (filter) {
      case CoinEnum.gainers:
        return coins
            .where((coin) => coin.priceChangePercentage24h > 0)
            .toList();

      case CoinEnum.losers:
        return coins
            .where((coin) => coin.priceChangePercentage24h < 0)
            .toList();

      case CoinEnum.trending:
        return coins.take(10).toList();

      case CoinEnum.all:
        return coins;
    }
  }

  // =========================
  // SEARCH LOGIC
  // =========================
  List<CoinEntity> _applySearch(List<CoinEntity> coins, String query) {
    if (query.isEmpty) return coins;

    return coins.where((coin) {
      return coin.name.toLowerCase().contains(query) ||
          coin.symbol.toLowerCase().contains(query);
    }).toList();
  }
}
