import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/store_provider.dart';
import '../theme/app_theme.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: TextField(
        onChanged: context.read<StoreProvider>().setQuery,
        cursorColor: AppColors.accent,
        style: AppText.sans(size: 15),
        decoration: InputDecoration(
          hintText: 'Cari game',
          hintStyle: AppText.sans(size: 15, color: AppColors.muted),
          prefixIcon:
              const Icon(Icons.search, color: AppColors.muted, size: 20),
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.line),
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: AppColors.cream),
          ),
        ),
      ),
    );
  }
}
