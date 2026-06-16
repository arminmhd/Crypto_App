import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/core/routes/app_routes.dart';
import 'package:crypto_app/core/utils/responsive.dart';
import 'package:crypto_app/features/crypto/domain/entities/coin_entity.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/home/wave_chart.dart';
import 'package:flutter/material.dart';

class CoinTile extends StatelessWidget {
  final CoinEntity coin;

  const CoinTile({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    final isPositive = coin.priceChangePercentage24h >= 0;

    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.coinDetail, arguments: coin);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            // 🪙 Coin Image
            Container(
              width: 40.w(context),
              height: 40.h(context),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(coin.image, fit: BoxFit.cover),
              ),
            ),
            SizedBox(width: 12.w(context)),

            // 📊 Name + Symbol
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coin.name,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    coin.symbol.toUpperCase(),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SizedBox(
                height: 50,
                child: CryptoChart(
                  prices: coin.sparkline,
                  isPositive: coin.priceChangePercentage24h >= 0,
                ),
              ),
            ),
            SizedBox(width: 12.w(context)),

            // 💰 Price + Change
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "\$${coin.currentPrice.toStringAsFixed(2)}",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  "${isPositive ? '+' : ''}${coin.priceChangePercentage24h.toStringAsFixed(2)}%",
                  style: TextStyle(
                    color: isPositive ? AppColors.success : AppColors.danger,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
