import 'package:crypto_app/core/utils/responsive.dart';
import 'package:crypto_app/features/crypto/domain/entities/coin_entity.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/home/top_movers_card.dart';
import 'package:flutter/material.dart';

class TopGainersSection extends StatelessWidget {
  final List<CoinEntity> coins;

  const TopGainersSection({super.key, required this.coins});

  @override
  Widget build(BuildContext context) {
    final topGainers = [...coins]
      ..sort(
        (a, b) =>
            b.priceChangePercentage24h.compareTo(a.priceChangePercentage24h),
      );

    return SizedBox(
      height: 200.h(context),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: topGainers.length > 3 ? 3 : topGainers.length,
        itemBuilder: (context, index) {
          return SizedBox(
            width: 120.w(context),
            child: TopMoversCard(coin: topGainers[index]),
          );
        },
      ),
    );
  }
}
