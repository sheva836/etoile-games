import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game.dart';
import '../providers/store_provider.dart';
import '../theme/app_theme.dart';
import '../utils_format.dart';
import 'game_image.dart';

class HeroCarousel extends StatefulWidget {
  const HeroCarousel({super.key});

  @override
  State<HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<HeroCarousel> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final games = context.watch<StoreProvider>().featuredGames;
    return Column(
      children: [
        SizedBox(
          height: 270,
          child: PageView.builder(
            itemCount: games.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (context, i) => _HeroSlide(game: games[i]),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(games.length, (i) {
            final active = i == _page;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 22 : 8,
              height: 3,
              color: active ? AppColors.cream : AppColors.line,
            );
          }),
        ),
      ],
    );
  }
}

class _HeroSlide extends StatelessWidget {
  final Game game;
  const _HeroSlide({required this.game});

  @override
  Widget build(BuildContext context) {
    final inCart = context.watch<StoreProvider>().isInCart(game.id);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            GameImage(url: game.imageUrl, title: game.title),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0xF20F1115)],
                  stops: [0.25, 1],
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    game.genre.toUpperCase(),
                    style: AppText.sans(
                        size: 11,
                        weight: FontWeight.w700,
                        spacing: 2,
                        color: AppColors.accent),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    game.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.serif(
                        size: 34, weight: FontWeight.w700, height: 1.0),
                  ),
                  const SizedBox(height: 4),
                  Text(game.developer,
                      style: AppText.sans(size: 12, color: AppColors.muted)),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(child: _Price(game: game)),
                      GestureDetector(
                        onTap: () =>
                            context.read<StoreProvider>().toggleCart(game.id),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: inCart ? AppColors.line : AppColors.cream,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            inCart ? 'Di keranjang' : 'Tambah',
                            style: AppText.sans(
                              size: 12,
                              weight: FontWeight.w700,
                              color: inCart
                                  ? AppColors.cream
                                  : AppColors.background,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Price extends StatelessWidget {
  final Game game;
  const _Price({required this.game});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (game.hasDiscount)
          Row(
            children: [
              Text('-${game.discount}%',
                  style: AppText.sans(
                      size: 11,
                      weight: FontWeight.w700,
                      color: AppColors.accent)),
              const SizedBox(width: 6),
              Text(
                formatRupiah(game.price),
                style: AppText.sans(size: 11, color: AppColors.muted)
                    .copyWith(decoration: TextDecoration.lineThrough),
              ),
            ],
          ),
        Text(formatRupiah(game.finalPrice),
            style: AppText.serif(size: 22, weight: FontWeight.w700)),
      ],
    );
  }
}
