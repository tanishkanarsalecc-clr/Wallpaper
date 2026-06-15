import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

class DownloadService {

  Future<String> downloadWallpaper(
      String imageUrl) async {

    Directory directory =
    await getApplicationDocumentsDirectory();

    String fileName =
        "${DateTime.now().millisecondsSinceEpoch}.jpg";

    String path =
        "${directory.path}/$fileName";

    await Dio().download(
      imageUrl,
      path,
    );

    return path;
  }
}