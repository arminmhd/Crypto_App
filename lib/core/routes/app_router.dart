import 'package:crypto_app/core/routes/app_routes.dart';
import 'package:crypto_app/features/crypto/domain/entities/coin_entity.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_event.dart';
import 'package:crypto_app/features/crypto/presentation/pages/coin_detail_page.dart';
import 'package:crypto_app/features/crypto/presentation/pages/home_page.dart';
import 'package:crypto_app/features/crypto/presentation/pages/search_page.dart';
import 'package:crypto_app/features/crypto/presentation/pages/splash_page.dart';
import 'package:crypto_app/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (context) => const SplashPage());
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (_) => sl<CoinBloc>()..add(LoadCoinEvent()),
            child: const HomePage(),
          ),
        );
      case AppRoutes.coinDetail:
        final coin = settings.arguments as CoinEntity;
        return MaterialPageRoute(
          builder: (context) => CoinDetailPage(coin: coin),
        );
      case AppRoutes.search:
        return MaterialPageRoute(builder: (context) => SearchPage());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Route not found"))),
        );
    }
  }
}
