import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game.dart';
import '../providers/store_provider.dart';
import '../theme/app_theme.dart';
import '../utils_format.dart';
import 'game_image.dart';

class GameCard extends StatelessWidget {
  final Game game;
  const GameCard({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<StoreProvider>();
    final wished = store.isWishlisted(game.id);
    final inCart = store.isInCart(game.id);

    return Card(
      color: AppColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
        side: BorderSide(color: AppColors.goldDim, width: 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Stack(
              fit: StackFit.expand,
              children: [
                GameImage(url: game.imageUrl, title: game.title),
                Positioned(
                  top: 6,
                  right: 6,
                  child: GestureDetector(
                    onTap: () => context
                        .read<StoreProvider>()
                        .toggleWishlist(game.id),
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: AppColors.background.withOpacity(0.7),
                        border:
                            Border.all(color: AppColors.goldDim, width: 0.6),
                      ),
                      child: Icon(
                        wished ? Icons.favorite : Icons.favorite_border,
                        size: 16,
                        color: wished ? AppColors.wishlist : AppColors.cream,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    game.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.serif(size: 16, weight: FontWeight.w700),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        game.genre.toUpperCase(),
                        style: AppText.sans(
                            size: 9,
                            color: AppColors.muted,
                            spacing: 1.5,
                            weight: FontWeight.w700),
                      ),
                      const Spacer(),
                      const Icon(Icons.star, size: 12, color: AppColors.gold),
                      const SizedBox(width: 3),
                      Text(game.rating.toString(),
                          style: AppText.sans(size: 11)),
                    ],
                  ),
                  const Spacer(),
                  _PriceRow(game: game),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 32,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor:
                            inCart ? AppColors.gold : Colors.transparent,
                        side: const BorderSide(
                            color: AppColors.gold, width: 0.8),
                        padding: EdgeInsets.zero,
                        shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero),
                      ),
                      onPressed: () =>
                          context.read<StoreProvider>().toggleCart(game.id),
                      child: Text(
                        inCart ? 'DI KERANJANG' : 'TAMBAHKAN',
                        style: AppText.sans(
                          size: 10,
                          weight: FontWeight.w700,
                          spacing: 1.5,
                          color: inCart
                              ? AppColors.background
                              : AppColors.gold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final Game game;
  const _PriceRow({required this.game});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (game.hasDiscount)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 7),
            color: AppColors.crimson,
            child: Text('-${game.discount}%',
                style: AppText.sans(size: 11, weight: FontWeight.w700)),
          ),
        if (game.hasDiscount) const SizedBox(width: 6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (game.hasDiscount)
                Text(
                  formatRupiah(game.price),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.sans(size: 10, color: AppColors.muted)
                      .copyWith(decoration: TextDecoration.lineThrough),
                ),
              Text(
                formatRupiah(game.finalPrice),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppText.serif(
                    size: 16, weight: FontWeight.w700, color: AppColors.gold),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
