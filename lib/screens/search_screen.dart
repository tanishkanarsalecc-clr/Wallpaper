import 'package:flutter/material.dart';

import '../data/wallpaper_data.dart';
import '../models/wallpaper_model.dart';
import '../widgets/wallpaper_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() =>
      _SearchScreenState();
}

class _SearchScreenState
    extends State<SearchScreen> {

  String query = "";

  @override
  Widget build(BuildContext context) {

    List<WallpaperModel> results =
    wallpapers.where((wallpaper) {

      return wallpaper.title
          .toLowerCase()
          .contains(
        query.toLowerCase(),
      );

    }).toList();

    return Scaffold(

      appBar: AppBar(
        title:
        const Text("Search Wallpapers"),
      ),

      body: Column(
        children: [

          Padding(
            padding:
            const EdgeInsets.all(15),

            child: TextField(

              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },

              decoration:
              InputDecoration(

                hintText:
                "Search wallpapers...",

                prefixIcon:
                const Icon(
                    Icons.search),

                suffixIcon:
                query.isNotEmpty

                    ? IconButton(
                  onPressed: () {

                    setState(() {
                      query = "";
                    });

                  },
                  icon: const Icon(
                      Icons.clear),
                )

                    : null,
              ),
            ),
          ),

          Expanded(

            child: results.isEmpty

                ? const Center(
              child: Text(
                "No wallpapers found",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            )

                : GridView.builder(

              padding:
              const EdgeInsets.all(
                  10),

              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(

                crossAxisCount: 2,

                crossAxisSpacing: 10,

                mainAxisSpacing: 10,

                childAspectRatio:
                0.65,
              ),

              itemCount:
              results.length,

              itemBuilder:
                  (context, index) {

                return WallpaperCard(
                  wallpaper:
                  results[index],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}