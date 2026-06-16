import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/core/constants/app_strings.dart';
import 'package:crypto_app/core/routes/app_routes.dart';
import 'package:flutter/material.dart';

class CoinSearchBar extends StatelessWidget {
  const CoinSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.search);
      },
      decoration: InputDecoration(
        hintText: AppStrings.searchCoins,
        prefixIconColor: AppColors.textSecondary,
        hintStyle: Theme.of(context).textTheme.bodySmall,
        prefixIcon: const Icon(Icons.search),
        fillColor: AppColors.card,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
