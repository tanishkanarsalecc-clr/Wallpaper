import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../data/wallpaper_data.dart';
import '../models/wallpaper_model.dart';
import '../widgets/category_chip.dart';
import '../widgets/wallpaper_card.dart';
import 'favorite_screen.dart';
import 'search_screen.dart';
import '../services/wallpaper_service.dart';
import 'random_wallpaper_screen.dart';
import '../widgets/trending_section.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  String selectedCategory = "All";

  final WallpaperService
  wallpaperService =
  WallpaperService();

  final List<String> categories = [
    "All",
    "Nature",
    "Space",
    "Games",
    "Cars",
    "Technology",
    "Anime",
    "Abstract",
  ];

  List<WallpaperModel>
  get filteredWallpapers {

    if (selectedCategory == "All") {
      return wallpapers;
    }

    return wallpapers
        .where(
          (wallpaper) =>
      wallpaper.category ==
          selectedCategory,
    )
        .toList();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title:
        const Text("Wallpaper Hub"),
        actions: [

          IconButton(
            icon:
            const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                  const SearchScreen(),
                ),
              );
            },
          ),

          IconButton(
            icon:
            const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                  const FavoriteScreen(),
                ),
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [

          Container(
            margin:
            const EdgeInsets.all(15),

            height: 180,

            decoration: BoxDecoration(
              borderRadius:
              BorderRadius.circular(20),

              gradient:
              const LinearGradient(
                colors: [
                  Colors.deepPurple,
                  Colors.blue,
                ],
              ),
            ),

            child: const Center(
              child: Text(
                "Discover Amazing Wallpapers",
                textAlign:
                TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(
              left: 15,
              top: 10,
              bottom: 10,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Trending Wallpapers",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const TrendingSection(),

          SizedBox(
            height: 60,
            child: ListView.builder(
              padding:
              const EdgeInsets
                  .symmetric(
                horizontal: 10,
              ),

              scrollDirection:
              Axis.horizontal,

              itemCount:
              categories.length,

              itemBuilder:
                  (context, index) {

                return CategoryChip(
                  title:
                  categories[index],

                  selected:
                  selectedCategory ==
                      categories[
                      index],

                  onTap: () {
                    setState(() {
                      selectedCategory =
                      categories[
                      index];
                    });
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: Padding(
              padding:
              const EdgeInsets
                  .symmetric(
                horizontal: 10,
                  vertical: 10
              ),

              child:
              MasonryGridView.count(

                crossAxisCount: 2,

                mainAxisSpacing: 10,

                crossAxisSpacing: 10,

                itemCount:
                filteredWallpapers
                    .length,

                itemBuilder:
                    (context, index) {

                  return SizedBox(
                    height:
                    index.isEven
                        ? 260
                        : 330,

                    child:
                    WallpaperCard(
                      wallpaper:
                      filteredWallpapers[
                      index],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}