import 'package:flutter/material.dart';

import '../../../../../core/utils/market_formatters.dart';
import '../../../domain/models/crypto_coin.dart';
import '../../shared/coin_avatar.dart';
import '../../shared/price_change_badge.dart';

class DetailsHeader extends StatelessWidget {
  const DetailsHeader({required this.coin, super.key});

  final CryptoCoin coin;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE4E8EB)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CoinAvatar(
                  imageUrl: coin.imageUrl,
                  symbol: coin.symbol,
                  size: 64,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        coin.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${coin.symbol} / Rank #${coin.marketCapRank}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.blueGrey.shade700,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: Text(
                    MarketFormatters.usd(coin.currentPrice),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                PriceChangeBadge(value: coin.priceChangePercentage24h),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
