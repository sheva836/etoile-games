import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/store_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_bar.dart';
import '../widgets/category_tabs.dart';
import '../widgets/game_row.dart';
import '../widgets/hero_carousel.dart';
import '../widgets/popular_strip.dart';
import '../widgets/search_field.dart';
import '../widgets/section_title.dart';
import '../widgets/store_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final games = context.watch<StoreProvider>().filteredGames;

    return Scaffold(
      bottomNavigationBar: const CartBar(),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StoreHeader(),
                  SearchField(),
                  HeroCarousel(),
                  PopularStrip(),
                  SectionHeader('Semua Game'),
                  CategoryTabs(),
                  SizedBox(height: 4),
                ],
              ),
            ),
            if (games.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  child: Center(
                    child: Text('Game tidak ditemukan',
                        style: AppText.sans(color: AppColors.muted)),
                  ),
                ),
              )
            else
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) => GameRow(game: games[i]),
                  childCount: games.length,
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}
