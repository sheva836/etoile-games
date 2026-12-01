import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/store_provider.dart';
import '../theme/app_theme.dart';

class StoreHeader extends StatelessWidget {
  const StoreHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final store = context.watch<StoreProvider>();
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Icon(Icons.auto_awesome, size: 18, color: AppColors.accent),
          const SizedBox(width: 8),
          Text('Etoile',
              style: AppText.serif(
                  size: 30, weight: FontWeight.w700, style: FontStyle.italic)),
          const SizedBox(width: 6),
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text('GAMES',
                style: AppText.sans(
                    size: 11,
                    weight: FontWeight.w700,
                    spacing: 3,
                    color: AppColors.muted)),
          ),
          const Spacer(),
          Badge(
            label: Text('${store.wishlistCount}'),
            isLabelVisible: store.wishlistCount > 0,
            backgroundColor: AppColors.accent,
            textColor: Colors.white,
            child: const Icon(Icons.favorite_border, size: 22),
          ),
          const SizedBox(width: 22),
          Badge(
            label: Text('${store.cartCount}'),
            isLabelVisible: store.cartCount > 0,
            backgroundColor: AppColors.accent,
            textColor: Colors.white,
            child: const Icon(Icons.shopping_bag_outlined, size: 22),
          ),
        ],
      ),
    );
  }
}
