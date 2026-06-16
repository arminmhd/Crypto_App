import 'package:crypto_app/features/crypto/domain/entities/market_entity.dart';

abstract class MarketState {}

class MarketLoading extends MarketState {}

class MarketLoaded extends MarketState {
  final MarketEntity market;
  MarketLoaded(this.market);
}

class MarketError extends MarketState {
  final String message;
  MarketError(this.message);
}
