import 'package:flutter/material.dart';

import '../../../domain/models/crypto_coin.dart';
import '../../shared/empty_state.dart';
import 'crypto_list_tile.dart';
import 'crypto_search_field.dart';

class CryptoListBody extends StatelessWidget {
  const CryptoListBody({
    required this.coins,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.onCoinSelected,
    required this.onFavoritePressed,
    super.key,
  });

  final List<CryptoCoin> coins;
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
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
        if (coins.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyState(
              title: searchQuery.isEmpty ? 'Немає даних' : 'Нічого не знайдено',
              message: searchQuery.isEmpty
                  ? 'Спробуйте оновити список свайпом вниз.'
                  : 'Змініть назву або тікер у пошуку.',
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
