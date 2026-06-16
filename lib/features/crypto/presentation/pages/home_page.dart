import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_event.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_state.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/market/market_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/market/market_state.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/home/coin_list.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/home/coin_search_bar.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/home/home_header.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/home/market_overview_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController controller = ScrollController();

  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      final state = context.read<CoinBloc>().state;

      if (state is CoinLoaded) {
        if (state.isLoadingMore || !state.hasMore) return;

        if (controller.position.pixels >=
            controller.position.maxScrollExtent - 200) {
          context.read<CoinBloc>().add(LoadMoreCoinEvent());
        }
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CoinBloc, CoinState>(
        builder: (context, coinState) {
          return ListView(
            controller: controller,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 40),
            children: [
              const HomeHeader(),
              const SizedBox(height: 20),

              BlocBuilder<MarketBloc, MarketState>(
                builder: (context, state) {
                  if (state is MarketLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is MarketLoaded) {
                    return MarketOverviewCard(market: state.market);
                  }
                  if (state is MarketError) {
                    return Text(state.message);
                  }
                  return const SizedBox();
                },
              ),

              const SizedBox(height: 20),
              const CoinSearchBar(),
              const SizedBox(height: 20),

              BlocBuilder<CoinBloc, CoinState>(
                builder: (context, state) {
                  if (state is CoinLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is CoinLoaded) {
                    return CoinList(
                      coins: state.coins,
                      isLoadingMore: state.isLoadingMore,
                    );
                  }

                  if (state is CoinError) {
                    return Text(state.message);
                  }

                  return const SizedBox();
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
