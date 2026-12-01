import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game.dart';
import '../providers/store_provider.dart';
import '../theme/app_theme.dart';
import '../utils_format.dart';
import 'game_image.dart';
import 'heart_button.dart';
import 'section_title.dart';

class PopularStrip extends StatelessWidget {
  const PopularStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final games = context.watch<StoreProvider>().popularGames;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader('Terpopuler'),
        SizedBox(
          height: 176,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: games.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) => _PopularCard(game: games[i], rank: i + 1),
          ),
        ),
      ],
    );
  }
}

class _PopularCard extends StatelessWidget {
  final Game game;
  final int rank;
  const _PopularCard({required this.game, required this.rank});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: SizedBox(
        width: 190,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 90,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  GameImage(url: game.imageUrl, title: game.title),
                  Positioned(
                    left: 10,
                    bottom: -4,
                    child: Text(
                      '$rank',
                      style: AppText.serif(
                        size: 44,
                        weight: FontWeight.w700,
                        style: FontStyle.italic,
                      ).copyWith(shadows: const [
                        Shadow(blurRadius: 10, color: Colors.black),
                      ]),
                    ),
                  ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: HeartButton(gameId: game.id, onImage: true),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(game.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.sans(size: 13, weight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(game.genre,
                      style: AppText.sans(size: 11, color: AppColors.muted)),
                  const SizedBox(height: 4),
                  Text(formatRupiah(game.finalPrice),
                      style: AppText.serif(size: 16, weight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
