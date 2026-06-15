import 'package:flutter/material.dart';

import '../data/wallpaper_data.dart';
import 'wallpaper_card.dart';

class TrendingSection extends StatelessWidget {
  const TrendingSection({super.key});

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: 250,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,

        itemCount: 8,

        itemBuilder: (context, index) {

          return SizedBox(
            width: 180,

            child: Padding(
              padding:
              const EdgeInsets.all(8),

              child: WallpaperCard(
                wallpaper:
                wallpapers[index],
              ),
            ),
          );
        },
      ),
    );
  }
}