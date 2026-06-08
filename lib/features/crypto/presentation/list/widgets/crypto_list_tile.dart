import 'package:flutter/material.dart';

import '../../../../../core/utils/market_formatters.dart';
import '../../../domain/models/crypto_coin.dart';
import '../../shared/coin_avatar.dart';
import '../../shared/price_change_badge.dart';

class CryptoListTile extends StatelessWidget {
  const CryptoListTile({
    required this.coin,
    required this.onTap,
    required this.onFavoritePressed,
    super.key,
  });

  final CryptoCoin coin;
  final VoidCallback onTap;
  final VoidCallback onFavoritePressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              CoinAvatar(imageUrl: coin.imageUrl, symbol: coin.symbol),
              const SizedBox(width: 12),
              Expanded(child: CoinTitle(coin: coin)),
              const SizedBox(width: 12),
              CoinPriceBlock(coin: coin),
              const SizedBox(width: 4),
              IconButton(
                tooltip: coin.isFavorite
                    ? 'Прибрати з обраного'
                    : 'Додати в обране',
                onPressed: onFavoritePressed,
                icon: Icon(
                  coin.isFavorite
                      ? Icons.star_rounded
                      : Icons.star_outline_rounded,
                ),
                color: const Color(0xFFE3A008),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CoinTitle extends StatelessWidget {
  const CoinTitle({required this.coin, super.key});

  final CryptoCoin coin;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          coin.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          '#${coin.marketCapRank} / ${coin.symbol}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.blueGrey.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class CoinPriceBlock extends StatelessWidget {
  const CoinPriceBlock({required this.coin, super.key});

  final CryptoCoin coin;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 88, maxWidth: 112),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            MarketFormatters.usd(coin.currentPrice),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          PriceChangeBadge(value: coin.priceChangePercentage24h),
        ],
      ),
    );
  }
}
