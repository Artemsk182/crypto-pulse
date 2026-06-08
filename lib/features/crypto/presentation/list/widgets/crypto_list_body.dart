import 'package:flutter/material.dart';

import '../../../domain/models/crypto_coin.dart';
import '../../shared/empty_state.dart';
import '../crypto_list_view_model.dart';
import 'crypto_list_filter_bar.dart';
import 'crypto_list_tile.dart';
import 'crypto_search_field.dart';

class CryptoListBody extends StatelessWidget {
  const CryptoListBody({
    required this.coins,
    required this.searchQuery,
    required this.filter,
    required this.onSearchChanged,
    required this.onFilterChanged,
    required this.onCoinSelected,
    required this.onFavoritePressed,
    super.key,
  });

  final List<CryptoCoin> coins;
  final String searchQuery;
  final CryptoListFilter filter;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<CryptoListFilter> onFilterChanged;
  final ValueChanged<CryptoCoin> onCoinSelected;
  final ValueChanged<CryptoCoin> onFavoritePressed;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: CryptoSearchField(
            value: searchQuery,
            onChanged: onSearchChanged,
          ),
        ),
        SliverToBoxAdapter(
          child: CryptoListFilterBar(
            filter: filter,
            onChanged: onFilterChanged,
          ),
        ),
        if (coins.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: _CryptoListEmptyState(
              searchQuery: searchQuery,
              filter: filter,
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            sliver: SliverList.separated(
              itemBuilder: (context, index) {
                final coin = coins[index];
                return CryptoListTile(
                  coin: coin,
                  onTap: () => onCoinSelected(coin),
                  onFavoritePressed: () => onFavoritePressed(coin),
                );
              },
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemCount: coins.length,
            ),
          ),
      ],
    );
  }
}

class _CryptoListEmptyState extends StatelessWidget {
  const _CryptoListEmptyState({
    required this.searchQuery,
    required this.filter,
  });

  final String searchQuery;
  final CryptoListFilter filter;

  @override
  Widget build(BuildContext context) {
    if (searchQuery.isNotEmpty) {
      return const EmptyState(
        title: 'Нічого не знайдено',
        message: 'Змініть назву або тікер у пошуку.',
      );
    }

    if (filter == CryptoListFilter.favorites) {
      return const EmptyState(
        title: 'Немає обраних',
        message: 'Натисніть зірку біля монети, щоб додати її сюди.',
        icon: Icons.star_outline_rounded,
      );
    }

    return const EmptyState(
      title: 'Немає даних',
      message: 'Спробуйте оновити список свайпом вниз.',
    );
  }
}
