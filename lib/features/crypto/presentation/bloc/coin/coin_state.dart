import 'package:equatable/equatable.dart';
import '../../../domain/entities/coin_entity.dart';
import '../../../domain/entities/coin_enum.dart';

abstract class CoinState extends Equatable {
  const CoinState();

  @override
  List<Object?> get props => [];
}

class CoinInitial extends CoinState {}

class CoinLoading extends CoinState {}

class CoinError extends CoinState {
  final String message;

  const CoinError(this.message);

  @override
  List<Object?> get props => [message];
}

class CoinLoaded extends CoinState {
  final List<CoinEntity> coins;
  final List<CoinEntity> filteredCoins;
  final int page;
  final bool hasMore;
  final bool isLoadingMore;
  final CoinEnum filter;
  final String searchQuery;
  final List<CoinEntity> visibleCoins;
  const CoinLoaded({
    required this.coins,
    required this.filteredCoins,
    required this.page,
    required this.hasMore,
    required this.isLoadingMore,
    required this.filter,
    required this.searchQuery,
    required this.visibleCoins,
  });

  CoinLoaded copyWith({
    List<CoinEntity>? coins,
    List<CoinEntity>? filteredCoins,
    List<CoinEntity>? visibleCoins,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
    CoinEnum? filter,
    String? searchQuery,
  }) {
    return CoinLoaded(
      coins: coins ?? this.coins,
      filteredCoins: filteredCoins ?? this.filteredCoins,
      visibleCoins: visibleCoins ?? this.visibleCoins,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      filter: filter ?? this.filter,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
    coins,
    filteredCoins,
    visibleCoins,
    page,
    hasMore,
    isLoadingMore,
    filter,
    searchQuery,
  ];
}
