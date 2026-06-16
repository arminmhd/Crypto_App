class CoinEntity {
  final String id;
  final String name;
  final String image;
  final String symbol;
  final String description;
  final double currentPrice;
  final double priceChangePercentage24h;

  final double marketCap;
  final double totalVolume;
  final double circulatingSupply;
  final double ath;
  final int marketCapRank;

  final List<double> sparkline;

  const CoinEntity({
    required this.id,
    required this.name,
    required this.image,
    required this.symbol,
    required this.currentPrice,
    required this.priceChangePercentage24h,
    required this.marketCap,
    required this.totalVolume,
    required this.circulatingSupply,
    required this.ath,
    required this.marketCapRank,
    required this.sparkline,
    required this.description,
  });
}
