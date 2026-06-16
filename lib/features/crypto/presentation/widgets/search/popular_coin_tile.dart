import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/features/crypto/domain/entities/coin_entity.dart';
import 'package:flutter/material.dart';

class PopularCoinTile extends StatelessWidget {
  final CoinEntity coin;

  const PopularCoinTile({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    final isPositive = coin.priceChangePercentage24h >= 0;

    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Image.network(coin.image, width: 32, height: 32),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  coin.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  coin.symbol.toUpperCase(),
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),

          // PRICE
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "\$${coin.currentPrice.toStringAsFixed(2)}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),

              // % CHANGE
              Text(
                "${isPositive ? '+' : ''}${coin.priceChangePercentage24h.toStringAsFixed(2)}%",
                style: TextStyle(
                  color: isPositive ? Colors.green : Colors.red,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
