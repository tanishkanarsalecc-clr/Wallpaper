import 'dart:math';

import '../data/wallpaper_data.dart';
import '../models/wallpaper_model.dart';

class WallpaperService {
  WallpaperModel getRandomWallpaper() {
    Random random = Random();

    return wallpapers[
    random.nextInt(
      wallpapers.length,
    )
    ];
  }

  WallpaperModel wallpaperOfDay() {
    int index =
        DateTime.now().day %
            wallpapers.length;

    return wallpapers[index];
  }
}
