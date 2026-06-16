class MarketEntity {
  final double marketCap;
  final double volume;
  final double btcDominance;
  final double marketChange24h;

  const MarketEntity({
    required this.marketCap,
    required this.volume,
    required this.btcDominance,
    required this.marketChange24h,
  });
}
