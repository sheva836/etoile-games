import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/store_provider.dart';
import '../theme/app_theme.dart';

class HeartButton extends StatelessWidget {
  final int gameId;
  final bool onImage;
  const HeartButton({super.key, required this.gameId, this.onImage = false});

  @override
  Widget build(BuildContext context) {
    final wished = context.watch<StoreProvider>().isWishlisted(gameId);
    final icon = Icon(
      wished ? Icons.favorite : Icons.favorite_border,
      size: onImage ? 16 : 20,
      color: wished ? AppColors.accent : AppColors.cream,
    );
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => context.read<StoreProvider>().toggleWishlist(gameId),
      child: onImage
          ? Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Color(0x99000000),
                shape: BoxShape.circle,
              ),
              child: icon,
            )
          : icon,
    );
  }
}
