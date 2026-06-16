import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/core/constants/app_strings.dart';
import 'package:crypto_app/features/crypto/domain/entities/coin_enum.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_event.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_state.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/home/coin_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CoinList extends StatelessWidget {
  final List coins;
  final bool isLoadingMore;

  const CoinList({super.key, required this.coins, this.isLoadingMore = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildFilters(context),

        ...coins.map((coin) => CoinTile(coin: coin)),

        if (isLoadingMore)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          ),
      ],
    );
  }
}

Widget _buildFilters(BuildContext context) {
  final state = context.watch<CoinBloc>().state;
  CoinEnum selectedFilter = CoinEnum.all;
  if (state is CoinLoaded) {
    selectedFilter = state.filter;
  }
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      _btn(
        context,
        AppStrings.all,
        selectedFilter == CoinEnum.all ? AppColors.primary : AppColors.card,
        AppColors.textPrimary,
        () => context.read<CoinBloc>().add(ChangeFilterEvent(CoinEnum.all)),
      ),
      _btn(
        context,
        AppStrings.trending,
        selectedFilter == CoinEnum.trending
            ? AppColors.primary
            : AppColors.card,
        AppColors.textSecondary,
        () =>
            context.read<CoinBloc>().add(ChangeFilterEvent(CoinEnum.trending)),
      ),
      _btn(
        context,
        AppStrings.gainers,
        selectedFilter == CoinEnum.gainers ? AppColors.primary : AppColors.card,
        AppColors.success,
        () => context.read<CoinBloc>().add(ChangeFilterEvent(CoinEnum.gainers)),
      ),
      _btn(
        context,
        AppStrings.losers,
        selectedFilter == CoinEnum.losers ? AppColors.primary : AppColors.card,
        AppColors.danger,
        () => context.read<CoinBloc>().add(ChangeFilterEvent(CoinEnum.losers)),
      ),
    ],
  );
}

Widget _btn(
  BuildContext context,
  String text,
  Color bg,
  Color textColor,
  void Function() onPressed,
) {
  return TextButton(
    onPressed: onPressed,
    style: TextButton.styleFrom(
      backgroundColor: bg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    child: Text(
      text,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(color: textColor),
    ),
  );
}
