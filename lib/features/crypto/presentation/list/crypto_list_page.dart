import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/crypto_repository.dart';
import '../../domain/models/crypto_coin.dart';
import '../details/coin_details_page.dart';
import '../details/coin_details_view_model.dart';
import '../shared/empty_state.dart';
import '../shared/error_banner.dart';
import 'widgets/crypto_list_body.dart';
import 'crypto_list_view_model.dart';

class CryptoListPage extends StatelessWidget {
  const CryptoListPage({super.key});

  static const routeName = '/home';

  @override
  Widget build(BuildContext context) {
    return Consumer<CryptoListViewModel>(
      builder: (context, viewModel, _) {
        final errorMessage = viewModel.errorMessage;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Crypto Pulse'),
            actions: [
              IconButton(
                tooltip: 'Оновити',
                onPressed: viewModel.isRefreshing
                    ? null
                    : () => viewModel.refreshMarkets(),
                icon: viewModel.isRefreshing
                    ? const SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.refresh_rounded),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: Column(
            children: [
              if (errorMessage != null)
                ErrorBanner(
                  message: errorMessage,
                  onDismissed: viewModel.clearError,
                ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: viewModel.refreshMarkets,
                  child: viewModel.isInitialLoading
                      ? const CryptoListLoadingBody()
                      : CryptoListBody(
                          coins: viewModel.filteredCoins,
                          searchQuery: viewModel.searchQuery,
                          filter: viewModel.filter,
                          onSearchChanged: viewModel.setSearchQuery,
                          onFilterChanged: viewModel.setFilter,
                          onCoinSelected: (coin) =>
                              _openDetails(context, coin, viewModel),
                          onFavoritePressed: viewModel.toggleFavorite,
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _openDetails(
    BuildContext context,
    CryptoCoin coin,
    CryptoListViewModel listViewModel,
  ) async {
    final repository = context.read<CryptoRepository>();

    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider(
          create: (_) =>
              CoinDetailsViewModel(repository: repository, initialCoin: coin)
                ..loadDetails(),
          child: const CoinDetailsPage(),
        ),
      ),
    );

    if (context.mounted) {
      await listViewModel.syncFromCache();
    }
  }
}

class CryptoListLoadingBody extends StatelessWidget {
  const CryptoListLoadingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      title: 'Завантажуємо курси',
      message: 'Підтягуємо локальний кеш і CoinGecko API.',
      icon: Icons.hourglass_top_rounded,
    );
  }
}
