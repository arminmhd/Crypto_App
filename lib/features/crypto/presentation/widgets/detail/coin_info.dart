import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/core/utils/responsive.dart';
import 'package:crypto_app/features/crypto/domain/entities/coin_entity.dart';
import 'package:flutter/material.dart';

class CoinInfo extends StatelessWidget {
  final CoinEntity coin;
  const CoinInfo({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    final isPositive = coin.priceChangePercentage24h >= 0;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 60.w(context),
                height: 60.h(context),
                child: Image.network(coin.image, fit: BoxFit.cover),
              ),
              SizedBox(width: 10.h(context)),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coin.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(
                    coin.symbol.toUpperCase(),
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 25.h(context)),

          Text(
            '\$${coin.currentPrice.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.displayLarge,
          ),
          SizedBox(height: 7.h(context)),
          Row(
            children: [
              Icon(
                isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                color: isPositive ? AppColors.success : AppColors.danger,
                size: 16,
              ),
              const SizedBox(width: 4),
              Text(
                '${coin.priceChangePercentage24h.toStringAsFixed(2)}%',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: isPositive ? AppColors.success : AppColors.danger,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
