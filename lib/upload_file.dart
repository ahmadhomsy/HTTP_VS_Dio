import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';

void uploadFileHttp() async {
  final request = http.MultipartRequest("POST", Uri.parse("url"));
  request.files.add(
    await http.MultipartFile.fromPath("file", "path/to/file.txt"),
  );
  final response = await request.send();
}

void uploadFileDio() async {
  final dio = Dio();
  final formData = FormData.fromMap({
    'file': await MultipartFile.fromFile("path/to/file.txt"),
  });
  final response = dio.post("url", data: formData);
}
