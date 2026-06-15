import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {
  static const String key = "favorites";

  Future<List<String>> getFavorites() async {
    final prefs =
    await SharedPreferences.getInstance();

    return prefs.getStringList(key) ?? [];
  }

  Future<bool> isFavorite(
      String wallpaperId) async {

    final favs = await getFavorites();

    return favs.contains(wallpaperId);
  }

  Future<void> addFavorite(
      String wallpaperId) async {

    final prefs =
    await SharedPreferences.getInstance();

    List<String> favs =
        prefs.getStringList(key) ?? [];

    if (!favs.contains(wallpaperId)) {
      favs.add(wallpaperId);
    }

    await prefs.setStringList(
      key,
      favs,
    );
  }

  Future<void> removeFavorite(
      String wallpaperId) async {

    final prefs =
    await SharedPreferences.getInstance();

    List<String> favs =
        prefs.getStringList(key) ?? [];

    favs.remove(wallpaperId);

    await prefs.setStringList(
      key,
      favs,
    );
  }

  Future<void> toggleFavorite(
      String wallpaperId) async {

    bool favorite =
    await isFavorite(
        wallpaperId);

    if (favorite) {
      await removeFavorite(
          wallpaperId);
    } else {
      await addFavorite(
          wallpaperId);
    }
  }
}