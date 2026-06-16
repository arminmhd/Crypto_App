import 'package:crypto_app/features/crypto/domain/entities/coin_detail_entity.dart';
import 'package:equatable/equatable.dart';
import '../../../../../core/enum/time_frame.dart';

class DetailState extends Equatable {
  final TimeFrame selectedTimeFrame;
  final List<double> prices;
  final bool isLoading;
  final String? error;

  final Map<TimeFrame, List<double>> cache;

  final CoinDetailEntity? coinDetail;

  final String? coinId; // 🔥 مهم
  final bool isAboutExpanded; // 🔥 مهم

  const DetailState({
    required this.selectedTimeFrame,
    required this.prices,
    required this.isLoading,
    this.error,
    this.cache = const {},
    this.coinDetail,
    this.coinId,
    this.isAboutExpanded = false,
  });

  factory DetailState.initial() {
    return const DetailState(
      selectedTimeFrame: TimeFrame.d7,
      prices: [],
      isLoading: false,
      error: null,
      cache: {},
      coinDetail: null,
      coinId: null,
      isAboutExpanded: false,
    );
  }

  DetailState copyWith({
    TimeFrame? selectedTimeFrame,
    List<double>? prices,
    bool? isLoading,
    String? error,
    Map<TimeFrame, List<double>>? cache,
    CoinDetailEntity? coinDetail,
    String? coinId,
    bool? isAboutExpanded,
  }) {
    return DetailState(
      selectedTimeFrame: selectedTimeFrame ?? this.selectedTimeFrame,
      prices: prices ?? this.prices,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      cache: cache ?? this.cache,
      coinDetail: coinDetail ?? this.coinDetail,
      coinId: coinId ?? this.coinId,
      isAboutExpanded: isAboutExpanded ?? this.isAboutExpanded,
    );
  }

  @override
  List<Object?> get props => [
    selectedTimeFrame,
    prices,
    isLoading,
    error,
    cache,
    coinDetail,
    coinId,
    isAboutExpanded,
  ];
}
