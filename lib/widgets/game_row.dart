import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game.dart';
import '../providers/store_provider.dart';
import '../theme/app_theme.dart';
import '../utils_format.dart';
import 'game_image.dart';
import 'heart_button.dart';

class GameRow extends StatelessWidget {
  final Game game;
  const GameRow({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    final inCart = context.watch<StoreProvider>().isInCart(game.id);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: SizedBox(
                    width: 96,
                    height: 46,
                    child: GameImage(url: game.imageUrl, title: game.title),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        game.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.sans(size: 14, weight: FontWeight.w600),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${game.genre} · ${game.developer}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.sans(size: 11, color: AppColors.muted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _Trailing(game: game, inCart: inCart),
              ],
            ),
          ),
          Container(height: 0.6, color: AppColors.line),
        ],
      ),
    );
  }
}

class _Trailing extends StatelessWidget {
  final Game game;
  final bool inCart;
  const _Trailing({required this.game, required this.inCart});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (game.hasDiscount)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('-${game.discount}%',
                  style: AppText.sans(
                      size: 11,
                      weight: FontWeight.w700,
                      color: AppColors.accent)),
              const SizedBox(width: 4),
              Text(
                formatRupiah(game.price),
                style: AppText.sans(size: 10, color: AppColors.muted)
                    .copyWith(decoration: TextDecoration.lineThrough),
              ),
            ],
          ),
        Text(formatRupiah(game.finalPrice),
            style: AppText.serif(size: 17, weight: FontWeight.w700)),
        const SizedBox(height: 6),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            HeartButton(gameId: game.id),
            const SizedBox(width: 14),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => context.read<StoreProvider>().toggleCart(game.id),
              child: Icon(
                inCart ? Icons.check_circle : Icons.add_circle_outline,
                size: 20,
                color: inCart ? AppColors.accent : AppColors.cream,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
