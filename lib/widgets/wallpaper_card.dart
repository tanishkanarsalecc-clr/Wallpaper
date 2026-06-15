import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/wallpaper_model.dart';
import '../screens/wallpaper_detail_screen.dart';

class WallpaperCard extends StatelessWidget {
  final WallpaperModel wallpaper;

  const WallpaperCard({
    super.key,
    required this.wallpaper,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                WallpaperDetailScreen(
                  wallpaper: wallpaper,
                ),
          ),
        );
      },
      child: Hero(
        tag: wallpaper.id,
        child: ClipRRect(
          borderRadius:
          BorderRadius.circular(20),
          child: CachedNetworkImage(
            imageUrl: wallpaper.imageUrl,
            fit: BoxFit.cover,
            placeholder:
                (context, url) =>
            const Center(
              child:
              CircularProgressIndicator(),
            ),
            errorWidget:
                (context, url, error) =>
                Container(
                  color: Colors.grey.shade900,
                  child: const Center(
                    child: Icon(
                      Icons.image_not_supported,
                    ),
                  ),
                ),
          ),
        ),
      ),
    );
  }
}