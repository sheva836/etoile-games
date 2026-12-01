import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game.dart';
import '../providers/store_provider.dart';
import '../theme/app_theme.dart';
import '../utils_format.dart';
import 'game_image.dart';
import 'section_title.dart';

class FeaturedBanner extends StatelessWidget {
  const FeaturedBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final games = context.watch<StoreProvider>().featuredGames;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Les Coups de Coeur'),
        SizedBox(
          height: 200,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: games.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) => _FeaturedCard(game: games[i]),
          ),
        ),
      ],
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final Game game;
  const _FeaturedCard({required this.game});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.gold, width: 0.8),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          GameImage(url: game.imageUrl, title: game.title),
          Container(color: const Color(0xFF3A2410).withOpacity(0.25)),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppColors.background.withOpacity(0.92),
                ],
                stops: const [0.35, 1],
              ),
            ),
          ),
          Positioned(
            top: 10,
            left: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.background.withOpacity(0.7),
                border: Border.all(color: AppColors.gold, width: 0.6),
              ),
              child: Text(
                game.genre.toUpperCase(),
                style: AppText.sans(
                    size: 9,
                    weight: FontWeight.w700,
                    color: AppColors.gold,
                    spacing: 1.5),
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 10,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        game.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.serif(
                            size: 22,
                            weight: FontWeight.w700,
                            style: FontStyle.italic),
                      ),
                      Text(
                        game.developer,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.sans(
                            size: 11, color: AppColors.muted, spacing: 0.5),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                if (game.hasDiscount)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 4),
                    color: AppColors.crimson,
                    child: Text('-${game.discount}%',
                        style: AppText.sans(
                            size: 12, weight: FontWeight.w700)),
                  ),
                const SizedBox(width: 8),
                Text(
                  formatRupiah(game.finalPrice),
                  style: AppText.serif(
                      size: 15, weight: FontWeight.w700, color: AppColors.gold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
