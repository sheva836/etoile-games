import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/store_provider.dart';
import '../theme/app_theme.dart';

class CategoryTabs extends StatelessWidget {
  const CategoryTabs({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<StoreProvider>();
    final cats = store.categories;
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 20),
        itemCount: cats.length,
        itemBuilder: (context, i) {
          final selected = store.category == cats[i];
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => context.read<StoreProvider>().setCategory(cats[i]),
            child: Padding(
              padding: const EdgeInsets.only(right: 22),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    cats[i],
                    style: AppText.sans(
                      size: 14,
                      weight: selected ? FontWeight.w700 : FontWeight.w400,
                      color: selected ? AppColors.cream : AppColors.muted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    height: 2,
                    width: 20,
                    color: selected ? AppColors.accent : Colors.transparent,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
