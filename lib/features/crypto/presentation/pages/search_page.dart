import 'package:crypto_app/features/crypto/presentation/bloc/search/search_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/search/search_event.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/search/search_state.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/search/popular_coin_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:crypto_app/core/utils/responsive.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_event.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coin/coin_state.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/search/search_input.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/search/search_result_tile.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/search/recent_search_chip.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  bool isSearching = false;
  @override
  void initState() {
    super.initState();
    context.read<SearchBloc>().add(LoadRecentSearches());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 🔍 INPUT
            Padding(
              padding: const EdgeInsets.all(12),
              child: SearchInput(
                onChanged: (value) {
                  setState(() {
                    isSearching = value.isNotEmpty;
                  });

                  context.read<CoinBloc>().add(SearchCoinEvent(value));
                  context.read<SearchBloc>().add(AddSearchQuery(value));
                },
              ),
            ),

            SizedBox(height: 10.h(context)),

            // 📊 BODY
            Expanded(
              child: isSearching ? _buildSearchResults() : _buildDefaultView(),
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // DEFAULT VIEW (Recent + Popular)
  // =========================
  Widget _buildDefaultView() {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        // 🕒 RECENT
        Text(
          "🕒 Recent Searches",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),

        BlocBuilder<SearchBloc, SearchState>(
          builder: (context, state) {
            if (state.recentSearches.isEmpty) {
              return const Text("No recent searches");
            }

            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: state.recentSearches.map((text) {
                return RecentSearchChip(
                  text: text,
                  onTap: () {
                    setState(() {
                      isSearching = true;
                    });

                    context.read<CoinBloc>().add(SearchCoinEvent(text));
                  },
                );
              }).toList(),
            );
          },
        ),

        SizedBox(height: 25),

        // 🔥 POPULAR
        Text("🔥 Popular Coins", style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 10),

        PopularCoinsSection(),
      ],
    );
  }

  // =========================
  // SEARCH RESULTS
  // =========================
  Widget _buildSearchResults() {
    return BlocBuilder<CoinBloc, CoinState>(
      builder: (context, state) {
        if (state is CoinLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is CoinError) {
          return Center(child: Text(state.message));
        }

        if (state is CoinLoaded) {
          final coins = state.coins;

          if (coins.isEmpty) {
            return const Center(child: Text("No coins found 😕"));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: coins.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final coin = coins[index];

              return SearchResultTile(coin: coin, onTap: () async {});
            },
          );
        }

        return const SizedBox();
      },
    );
  }
}
