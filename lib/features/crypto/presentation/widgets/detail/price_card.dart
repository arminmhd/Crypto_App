import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/core/constants/app_strings.dart';
import 'package:crypto_app/core/utils/responsive.dart';
import 'package:crypto_app/features/crypto/domain/entities/coin_entity.dart';
import 'package:flutter/material.dart';

class PriceCard extends StatelessWidget {
  final CoinEntity coin;
  const PriceCard({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w(context)),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: EdgeInsets.all(10),
        child: Column(
          children: [
            card(
              context,
              AppStrings.marketCap,
              NumberFormatter.compact(coin.marketCap),
            ),
            SizedBox(height: 7.h(context)),
            card(
              context,
              AppStrings.hVolume,
              NumberFormatter.compact(coin.totalVolume),
            ),
            SizedBox(height: 7.h(context)),
            card(
              context,
              AppStrings.allTimeHigh,
              NumberFormatter.compact(coin.ath),
            ),
            SizedBox(height: 7.h(context)),
            card(
              context,
              AppStrings.supply,
              '${NumberFormatter.compactPlain(coin.circulatingSupply)} ${coin.symbol.toUpperCase()}',
            ),
            SizedBox(height: 7.h(context)),
            card(context, AppStrings.rank, '#${coin.marketCapRank}'),
            SizedBox(height: 7.h(context)),
          ],
        ),
      ),
    );
  }
}

Widget card(BuildContext context, String label, String detail) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: Theme.of(context).textTheme.labelLarge),
      Text(detail, style: Theme.of(context).textTheme.bodyLarge),
    ],
  );
}

class NumberFormatter {
  static String compact(num value) {
    if (value >= 1e12) {
      return '\$${(value / 1e12).toStringAsFixed(2)}T';
    } else if (value >= 1e9) {
      return '\$${(value / 1e9).toStringAsFixed(2)}B';
    } else if (value >= 1e6) {
      return '\$${(value / 1e6).toStringAsFixed(2)}M';
    } else if (value >= 1e3) {
      return '\$${(value / 1e3).toStringAsFixed(2)}K';
    } else {
      return '\$${value.toStringAsFixed(2)}';
    }
  }

  static String compactPlain(num value) {
    if (value >= 1e12) {
      return '${(value / 1e12).toStringAsFixed(2)}T';
    } else if (value >= 1e9) {
      return '${(value / 1e9).toStringAsFixed(2)}B';
    } else if (value >= 1e6) {
      return '${(value / 1e6).toStringAsFixed(2)}M';
    } else if (value >= 1e3) {
      return '${(value / 1e3).toStringAsFixed(2)}K';
    } else {
      return value.toStringAsFixed(2);
    }
  }
}
