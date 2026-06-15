import 'package:flutter/material.dart';

import '../data/wallpaper_data.dart';
import '../models/wallpaper_model.dart';
import '../services/favorite_service.dart';
import '../widgets/wallpaper_card.dart';

class FavoriteScreen
    extends StatefulWidget {

  const FavoriteScreen({
    super.key,
  });

  @override
  State<FavoriteScreen>
  createState() =>
      _FavoriteScreenState();
}

class _FavoriteScreenState
    extends State<FavoriteScreen> {

  List<String> favoriteIds = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites()
  async {

    favoriteIds =
    await FavoriteService()
        .getFavorites();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {

    List<WallpaperModel>
    favoriteWallpapers =
    wallpapers.where((wallpaper) {

      return favoriteIds.contains(
        wallpaper.id,
      );

    }).toList();

    return Scaffold(

      appBar: AppBar(
        title:
        const Text("Favorites"),
      ),

      body:
      favoriteWallpapers.isEmpty

          ? const Center(
        child: Text(
          "No favorite wallpapers yet",
          style: TextStyle(
            fontSize: 18,
          ),
        ),
      )

          : GridView.builder(

        padding:
        const EdgeInsets
            .all(10),

        itemCount:
        favoriteWallpapers
            .length,

        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(

          crossAxisCount: 2,

          crossAxisSpacing:
          10,

          mainAxisSpacing:
          10,

          childAspectRatio:
          0.65,
        ),

        itemBuilder:
            (context, index) {

          return WallpaperCard(
            wallpaper:
            favoriteWallpapers[
            index],
          );
        },
      ),
    );
  }
}