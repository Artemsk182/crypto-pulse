import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/utils/market_formatters.dart';
import '../shared/error_banner.dart';
import '../shared/price_change_badge.dart';
import 'coin_details_view_model.dart';
import 'widgets/details_description_section.dart';
import 'widgets/details_favorite_button.dart';
import 'widgets/details_header.dart';
import 'widgets/details_stats_grid.dart';

class CoinDetailsPage extends StatelessWidget {
  const CoinDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CoinDetailsViewModel>(
      builder: (context, viewModel, _) {
        final coin = viewModel.coin;

        return Scaffold(
          appBar: AppBar(
            title: Text(coin.symbol),
            actions: [
              IconButton(
                tooltip: coin.isFavorite
                    ? 'Прибрати з обраного'
                    : 'Додати в обране',
                onPressed: viewModel.toggleFavorite,
                icon: Icon(
                  coin.isFavorite
                      ? Icons.star_rounded
                      : Icons.star_outline_rounded,
                ),
                color: const Color(0xFFE3A008),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              DetailsHeader(coin: coin),
              const SizedBox(height: 18),
              DetailsFavoriteButton(
                isFavorite: coin.isFavorite,
                onPressed: viewModel.toggleFavorite,
              ),
              if (viewModel.errorMessage != null) ...[
                const SizedBox(height: 12),
                ErrorBanner(message: viewModel.errorMessage!),
              ],
              const SizedBox(height: 18),
              DetailsStatsGrid(
                stats: [
                  DetailStat(
                    icon: Icons.attach_money_rounded,
                    label: 'Поточна ціна',
                    value: MarketFormatters.usd(coin.currentPrice),
                  ),
                  DetailStat(
                    icon: Icons.trending_up_rounded,
                    label: 'Зміна 24г',
                    value: MarketFormatters.percent(
                      coin.priceChangePercentage24h,
                    ),
                    trailing: PriceChangeBadge(
                      value: coin.priceChangePercentage24h,
                    ),
                  ),
                  DetailStat(
                    icon: Icons.account_balance_rounded,
                    label: 'Market Cap',
                    value: MarketFormatters.compactUsd(coin.marketCap),
                  ),
                  DetailStat(
                    icon: Icons.vertical_align_top_rounded,
                    label: 'High 24h',
                    value: coin.high24h == null
                        ? 'N/A'
                        : MarketFormatters.usd(coin.high24h!),
                  ),
                  DetailStat(
                    icon: Icons.vertical_align_bottom_rounded,
                    label: 'Low 24h',
                    value: coin.low24h == null
                        ? 'N/A'
                        : MarketFormatters.usd(coin.low24h!),
                  ),
                  DetailStat(
                    icon: Icons.schedule_rounded,
                    label: 'Оновлено',
                    value: MarketFormatters.updatedAt(coin.lastUpdated),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              DetailsDescriptionSection(
                description: coin.description,
                isLoading: viewModel.isLoadingDetails,
              ),
            ],
          ),
        );
      },
    );
  }
}
