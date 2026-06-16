import 'package:crypto_app/features/crypto/domain/entities/coin_entity.dart';
import 'package:crypto_app/features/crypto/domain/usecases/get_top_coins_usecase.dart';
import 'package:flutter/material.dart';
import 'package:crypto_app/injection_container.dart';
import 'popular_coin_tile.dart';

class PopularCoinsSection extends StatefulWidget {
  const PopularCoinsSection({super.key});

  @override
  State<PopularCoinsSection> createState() => _PopularCoinsSectionState();
}

class _PopularCoinsSectionState extends State<PopularCoinsSection> {
  late Future<List<CoinEntity>> futureCoins;

  @override
  void initState() {
    super.initState();
    futureCoins = sl<GetTopCoinsUseCase>().call();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CoinEntity>>(
      future: futureCoins,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Text("Failed to load popular coins");
        }

        final coins = snapshot.data ?? [];

        return Container(
          padding: const EdgeInsets.all(12),

          color: Colors.transparent,

          child: Column(
            children: coins.map((coin) {
              return PopularCoinTile(coin: coin);
            }).toList(),
          ),
        );
      },
    );
  }
}
