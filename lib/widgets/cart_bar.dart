import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/store_provider.dart';
import '../theme/app_theme.dart';
import '../utils_format.dart';

/// Bar ringkasan keranjang di bawah layar. Muncul hanya kalau keranjang terisi.
class CartBar extends StatelessWidget {
  const CartBar({super.key});

  void _openSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
      ),
      builder: (_) => const _CartSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = context.watch<StoreProvider>();
    if (store.cartCount == 0) return const SizedBox.shrink();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: GestureDetector(
          onTap: () => _openSheet(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            decoration: BoxDecoration(
              color: AppColors.cream,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.shopping_bag_outlined,
                    size: 20, color: AppColors.background),
                const SizedBox(width: 10),
                Text('${store.cartCount} game',
                    style: AppText.sans(
                        size: 13,
                        weight: FontWeight.w700,
                        color: AppColors.background)),
                const Spacer(),
                Text(formatRupiah(store.cartTotal),
                    style: AppText.serif(
                        size: 19,
                        weight: FontWeight.w700,
                        color: AppColors.background)),
                const SizedBox(width: 6),
                const Icon(Icons.keyboard_arrow_up,
                    color: AppColors.background),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CartSheet extends StatelessWidget {
  const _CartSheet();

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreProvider>(
      builder: (context, store, _) {
        final games = store.cartGames;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Keranjang',
                    style: AppText.serif(size: 28, weight: FontWeight.w700)),
                const SizedBox(height: 8),
                if (games.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Center(
                      child: Text('Keranjang kosong',
                          style: AppText.sans(color: AppColors.muted)),
                    ),
                  )
                else
                  Flexible(
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        for (final g in games)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(g.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppText.sans(
                                          size: 14, weight: FontWeight.w600)),
                                ),
                                Text(formatRupiah(g.finalPrice),
                                    style: AppText.serif(
                                        size: 16, weight: FontWeight.w700)),
                                const SizedBox(width: 10),
                                GestureDetector(
                                  onTap: () => context
                                      .read<StoreProvider>()
                                      .toggleCart(g.id),
                                  child: const Icon(Icons.close,
                                      size: 18, color: AppColors.muted),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                Container(height: 0.6, color: AppColors.line),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text('Total', style: AppText.sans(color: AppColors.muted)),
                    const Spacer(),
                    Text(formatRupiah(store.cartTotal),
                        style:
                            AppText.serif(size: 24, weight: FontWeight.w700)),
                  ],
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)),
                    ),
                    onPressed: games.isEmpty
                        ? null
                        : () {
                            final messenger = ScaffoldMessenger.of(context);
                            context.read<StoreProvider>().clearCart();
                            Navigator.of(context).pop();
                            messenger.showSnackBar(const SnackBar(
                              content: Text('Checkout berhasil (demo)'),
                            ));
                          },
                    child: Text('Checkout',
                        style: AppText.sans(
                            size: 14,
                            weight: FontWeight.w700,
                            color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
