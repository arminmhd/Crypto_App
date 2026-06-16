import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/core/constants/app_strings.dart';
import 'package:crypto_app/core/utils/responsive.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/market/market_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/splash/splash_cubit.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/splash/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit(
        coinBloc: context.read<CoinBloc>(),
        marketBloc: context.read<MarketBloc>(),
      )..start(),
      child: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) {
          if (state is SplashDone) {
            Navigator.pushReplacementNamed(context, '/home');
          }
        },
        child: Scaffold(body: SplashView()),
      ),
    );
  }
}

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.background, Color(0xFF0F172A)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(),
          Icon(
            Icons.currency_bitcoin,
            size: 250.sp(context),
            color: AppColors.primary,
          ),
          Text(
            AppStrings.appName,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          SizedBox(height: 24.h(context)),

          Text(
            AppStrings.appSubtitle,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Spacer(),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 48.w(context)),
            child: const LinearProgressIndicator(
              minHeight: 4,
              backgroundColor: AppColors.card,
              valueColor: AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),
          SizedBox(height: 24.h(context)),
          Text(AppStrings.loading),
          Spacer(),
        ],
      ),
    );
  }
}
