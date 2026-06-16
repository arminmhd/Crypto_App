import 'package:crypto_app/core/utils/responsive.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coindetail/detail_bloc.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coindetail/detail_event.dart';
import 'package:crypto_app/features/crypto/presentation/bloc/coindetail/detail_state.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/detail/about_coin_section.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/detail/chart_time_selector.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/detail/coin_chart.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/detail/coin_header.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/detail/coin_info.dart';
import 'package:crypto_app/features/crypto/presentation/widgets/detail/price_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/coin_entity.dart';
import '../../../../core/enum/time_frame.dart';

class CoinDetailPage extends StatefulWidget {
  final CoinEntity coin;

  const CoinDetailPage({super.key, required this.coin});

  @override
  State<CoinDetailPage> createState() => _CoinDetailPageState();
}

class _CoinDetailPageState extends State<CoinDetailPage> {
  @override
  void initState() {
    super.initState();
    final coinId = widget.coin.id;
    context.read<DetailBloc>().add(LoadCoinDetail(coinId));
    context.read<DetailBloc>().add(
      LoadCoinChart(coinId: widget.coin.id, timeFrame: TimeFrame.d7),
    );
  }

  @override
  Widget build(BuildContext context) {
    final coin = widget.coin;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 15.w(context),
          vertical: 20.h(context),
        ),
        child: ListView(
          children: [
            CoinHeader(),
            SizedBox(height: 20.h(context)),

            CoinInfo(coin: coin),

            SizedBox(height: 20.h(context)),
            // ⏱ TIME FRAME SELECTOR
            BlocBuilder<DetailBloc, DetailState>(
              builder: (context, state) {
                return TimeFrameSelector(
                  selected: state.selectedTimeFrame,
                  onChanged: (tf) {
                    context.read<DetailBloc>().add(
                      LoadCoinChart(coinId: coin.id, timeFrame: tf),
                    );
                  },
                );
              },
            ),
            SizedBox(height: 25.h(context)),

            // 📊 CHART
            BlocBuilder<DetailBloc, DetailState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return const SizedBox(
                    height: 250,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (state.error != null) {
                  return SizedBox(
                    height: 250.h(context),
                    child: Center(child: Text(state.error!)),
                  );
                }

                return CoinChart(prices: state.prices);
              },
            ),

            const SizedBox(height: 20),

            PriceCard(coin: coin),

            const SizedBox(height: 20),
            BlocBuilder<DetailBloc, DetailState>(
              builder: (context, state) {
                final detail = state.coinDetail;

                if (detail == null) {
                  return const SizedBox(
                    height: 100,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                return AboutCoinSection(coinDetailEntity: detail);
              },
            ),
          ],
        ),
      ),
    );
  }
}
