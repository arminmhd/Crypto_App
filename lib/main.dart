import 'package:crypto_app/core/routes/app_router.dart';
import 'package:crypto_app/core/routes/app_routes.dart';
import 'package:crypto_app/core/theme/app_theme.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_event.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coindetail/detail_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/market/market_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/market/market_event.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/search/search_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/pages/home_page.dart';
import 'package:crypto_app/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<CoinBloc>()..add(LoadCoinEvent())),
        BlocProvider(create: (_) => sl<MarketBloc>()..add(LoadMarketEvent())),
        BlocProvider(create: (_) => sl<DetailBloc>()),
        BlocProvider(create: (_) => sl<SearchBloc>()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRouter.generateRoute,
      theme: AppTheme.darkTheme(context),
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
