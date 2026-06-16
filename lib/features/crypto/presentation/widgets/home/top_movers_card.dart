import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/core/utils/responsive.dart';
import 'package:crypto_app/features/crypto/domain/entities/coin_entity.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/home/wave_chart.dart';
import 'package:flutter/material.dart';

class TopMoversCard extends StatelessWidget {
  final CoinEntity coin;
  const TopMoversCard({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    final isPositive = coin.priceChangePercentage24h >= 0;

    return Container(
      width: 105.w(context),
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Coin Image
          CircleAvatar(radius: 25, backgroundImage: NetworkImage(coin.image)),
          const SizedBox(height: 12),

          /// Symbol
          Text(
            coin.symbol.toUpperCase(),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 4),

          /// Full Name
          Text(
            coin.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),

          Row(
            children: [
              Icon(
                isPositive ? Icons.trending_up : Icons.trending_down,
                color: isPositive ? Colors.green : Colors.red,
                size: 18,
              ),

              const SizedBox(width: 4),

              Text(
                '${coin.priceChangePercentage24h.toStringAsFixed(2)}%',
                style: TextStyle(
                  color: isPositive ? AppColors.success : AppColors.danger,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          SizedBox(
            height: 50,
            width: double.infinity,
            child: CryptoChart(
              prices: coin.sparkline,
              isPositive: coin.priceChangePercentage24h >= 0,
            ),
          ),
        ],
      ),
    );
  }
}
