import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/store_provider.dart';
import '../theme/app_theme.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<StoreProvider>();
    final cats = store.categories;
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: cats.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final selected = store.category == cats[i];
          return GestureDetector(
            onTap: () => context.read<StoreProvider>().setCategory(cats[i]),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: selected ? AppColors.gold : Colors.transparent,
                border: Border.all(
                  color: selected ? AppColors.gold : AppColors.goldDim,
                  width: 0.8,
                ),
              ),
              child: Text(
                cats[i].toUpperCase(),
                style: AppText.sans(
                  size: 11,
                  weight: FontWeight.w700,
                  spacing: 1.5,
                  color: selected ? AppColors.background : AppColors.cream,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
