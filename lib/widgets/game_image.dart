import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Cover game. Kalau url kosong atau gagal dimuat, tampil placeholder judul.
class GameImage extends StatelessWidget {
  final String url;
  final String title;
  const GameImage({super.key, required this.url, required this.title});

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return _Placeholder(title: title);

    return Image.network(
      url,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(color: AppColors.surface);
      },
      errorBuilder: (context, error, stack) => _Placeholder(title: title),
    );
  }
}

class _Placeholder extends StatelessWidget {
  final String title;
  const _Placeholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      color: const Color(0xFF22252C),
      alignment: Alignment.center,
      child: Text(
        title,
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: AppText.serif(size: 15, style: FontStyle.italic),
      ),
    );
  }
}
