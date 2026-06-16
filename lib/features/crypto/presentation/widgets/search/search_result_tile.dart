import 'package:crypto_app/features/crypto/domain/entities/coin_entity.dart';
import 'package:flutter/material.dart';

class SearchResultTile extends StatelessWidget {
  final CoinEntity coin;
  final VoidCallback onTap;

  const SearchResultTile({super.key, required this.coin, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isPositive = coin.priceChangePercentage24h >= 0;

    return ListTile(
      onTap: onTap,

      leading: Image.network(coin.image, width: 32, height: 32),

      title: Text(
        coin.name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),

      subtitle: Text(coin.symbol.toUpperCase()),

      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text("\$${coin.currentPrice.toStringAsFixed(2)}"),
          const SizedBox(height: 2),
          Text(
            "${isPositive ? '+' : ''}${coin.priceChangePercentage24h.toStringAsFixed(2)}%",
            style: TextStyle(
              color: isPositive ? Colors.green : Colors.red,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
