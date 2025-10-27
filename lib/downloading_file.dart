import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';

// - You manually fetch the file bytes with http.get.
// - You must manually create a File instance and write the bytes using writeAsBytes.
// - No built-in progress tracking — you would need custom logic to track download progress.
void downloadFileHttp() async {
  final response = await http.get(Uri.parse("url"));
  final file = File("path");
  await file.writeAsBytes(response.bodyBytes);
}

// - Provides a simple download method with built-in progress tracking.
// - The onReceiveProgress callback gives you downloaded bytes and total bytes.
// - Easier to handle large files and show download progress in UI.
void downloadFileDio() async {
  final dio = Dio();
  await dio.download(
    "urlPath",
    "savePath",
    onReceiveProgress: (count, total) {
      if (total != -1) {
        print("progress : ${(count / total * 100).toStringAsFixed(0)}%");
      }
    },
  );
}
