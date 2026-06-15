import 'package:flutter/material.dart';

import '../models/wallpaper_model.dart';
import '../services/wallpaper_service.dart';
import 'wallpaper_detail_screen.dart';

class RandomWallpaperScreen
    extends StatelessWidget {

  const RandomWallpaperScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    WallpaperModel wallpaper =
    WallpaperService()
        .getRandomWallpaper();

    return WallpaperDetailScreen(
      wallpaper: wallpaper,
    );
  }
}