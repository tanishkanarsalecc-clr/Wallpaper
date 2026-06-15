import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../models/wallpaper_model.dart';
import '../services/favorite_service.dart';
import '../services/download_service.dart';

class WallpaperDetailScreen extends StatefulWidget {
  final WallpaperModel wallpaper;

  const WallpaperDetailScreen({
    super.key,
    required this.wallpaper,
  });

  @override
  State<WallpaperDetailScreen> createState() =>
      _WallpaperDetailScreenState();
}

class _WallpaperDetailScreenState
    extends State<WallpaperDetailScreen> {

  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    checkFavorite();
  }

  Future<void> checkFavorite() async {
    bool fav = await FavoriteService()
        .isFavorite(widget.wallpaper.id);

    setState(() {
      isFavorite = fav;
    });
  }

  Future<void> toggleFavorite() async {

    await FavoriteService()
        .toggleFavorite(
        widget.wallpaper.id);

    bool fav = await FavoriteService()
        .isFavorite(
        widget.wallpaper.id);

    setState(() {
      isFavorite = fav;
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          fav
              ? "Added to Favorites"
              : "Removed from Favorites",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Stack(
        children: [

          Hero(
            tag: widget.wallpaper.id,
            child: SizedBox.expand(
              child: Image.network(
                widget.wallpaper.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),

          
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black54,
                  Colors.transparent,
                  Colors.black87,
                ],
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding:
              const EdgeInsets.all(16),

              child: Column(
                children: [

                  Row(
                    children: [

                      CircleAvatar(
                        backgroundColor:
                        Colors.black54,

                        child: IconButton(
                          icon: const Icon(
                            Icons.arrow_back,
                          ),
                          onPressed: () {
                            Navigator.pop(
                                context);
                          },
                        ),
                      ),

                      const Spacer(),

                      CircleAvatar(
                        backgroundColor:
                        Colors.black54,

                        child: IconButton(
                          icon: const Icon(
                            Icons.share,
                          ),
                          onPressed: () {
                            Share.share(
                              widget.wallpaper
                                  .imageUrl,
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  Container(
                    padding:
                    const EdgeInsets.all(
                        20),

                    decoration:
                    BoxDecoration(
                      color:
                      Colors.black54,

                      borderRadius:
                      BorderRadius
                          .circular(
                          25),
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                      children: [

                        Text(
                          widget.wallpaper
                              .title,
                          style:
                          const TextStyle(
                            fontSize: 24,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        const SizedBox(
                            height: 8),

                        Text(
                          widget.wallpaper
                              .category,
                          style:
                          const TextStyle(
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(
                            height: 20),

                        Row(
                          children: [

                            Expanded(
                              child:
                              ElevatedButton
                                  .icon(
                                onPressed:
                                toggleFavorite,

                                icon: Icon(
                                  isFavorite
                                      ? Icons
                                      .favorite
                                      : Icons
                                      .favorite_border,
                                ),

                                label: Text(
                                  isFavorite
                                      ? "Favorited"
                                      : "Favorite",
                                ),
                              ),
                            ),

                            const SizedBox(
                                width: 10),

                            Expanded(
                              child:
                              ElevatedButton
                                  .icon(
                                onPressed:
                                    () {

                                  ScaffoldMessenger
                                      .of(
                                      context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content:
                                      Text(
                                        "Download feature coming in Part 7",
                                      ),
                                    ),
                                  );

                                },

                                icon: const Icon(
                                  Icons.download,
                                ),

                                label:
                                const Text(
                                  "Download",
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
