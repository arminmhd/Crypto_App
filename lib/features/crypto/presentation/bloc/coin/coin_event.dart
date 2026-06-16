import 'package:crypto_app/features/crypto/domain/entities/coin_enum.dart';
import 'package:equatable/equatable.dart';

abstract class CoinEvent extends Equatable {
  const CoinEvent();
  @override
  List<Object?> get props => [];
}

class LoadCoinEvent extends CoinEvent {}

class LoadMoreCoinEvent extends CoinEvent {}

class ChangeFilterEvent extends CoinEvent {
  final CoinEnum filter;
  const ChangeFilterEvent(this.filter);
}

class SearchCoinEvent extends CoinEvent {
  final String query;

  const SearchCoinEvent(this.query);
}
