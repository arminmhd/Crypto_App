import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/core/constants/app_strings.dart';
import 'package:crypto_app/core/utils/currency_formatter.dart';
import 'package:crypto_app/features/crypto/domain/entities/market_entity.dart';
import 'package:flutter/material.dart';

class MarketOverviewCard extends StatelessWidget {
  final MarketEntity market;

  const MarketOverviewCard({super.key, required this.market});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade900),
        color: AppColors.card,
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          // HEADER
          Row(
            children: [
              Text(
                AppStrings.marketOverview,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const Spacer(),
              Text(AppStrings.hVolume),
              const Icon(Icons.keyboard_arrow_down),
            ],
          ),

          const SizedBox(height: 10),

          // LABELS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.marketCap,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                AppStrings.hVolume,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                AppStrings.btcDominance,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),

          const SizedBox(height: 6),

          // VALUES (API DATA)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(CurrencyFormatter.formatNumber(market.marketCap)),
              Text(CurrencyFormatter.formatNumber(market.volume)),
              Text('${market.btcDominance.toStringAsFixed(1)}%'),
            ],
          ),

          const SizedBox(height: 10),

          // CHANGE ROW
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${market.marketChange24h.toStringAsFixed(2)}%',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: market.marketChange24h < 0 ? Colors.red : Colors.green,
                ),
              ),

              Text(
                '${market.volume.toStringAsFixed(2)}%',
                style: Theme.of(context).textTheme.bodySmall,
              ),

              Text(
                '${(market.btcDominance - 62).toStringAsFixed(2)}%',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: market.btcDominance - 62 >= 0
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
