import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/core/constants/app_strings.dart';
import 'package:crypto_app/features/crypto/domain/entities/coin_detail_entity.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coindetail/detail_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coindetail/detail_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AboutCoinSection extends StatelessWidget {
  final CoinDetailEntity coinDetailEntity;
  const AboutCoinSection({super.key, required this.coinDetailEntity});

  @override
  Widget build(BuildContext context) {
    final description = coinDetailEntity.description;
    final state = context.watch<DetailBloc>().state;
    if (description.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.about, style: Theme.of(context).textTheme.titleLarge),

          const SizedBox(height: 10),

          Text(
            description,
            maxLines: state.isAboutExpanded ? null : 4,
            overflow: state.isAboutExpanded
                ? TextOverflow.visible
                : TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall,
          ),

          const SizedBox(height: 8),

          GestureDetector(
            onTap: () {
              context.read<DetailBloc>().add(ToggleAboutExpansion());
            },
            child: Text(
              state.isAboutExpanded ? AppStrings.less : AppStrings.more,

              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
