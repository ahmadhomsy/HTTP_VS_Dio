import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';
import 'dart:convert';

//you need to manually decode
void fetchJsonFromHttp() async {
  final response = await http.get(Uri.parse("url"));
  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
  }
}

//DIO automatically decodes JSON responses
void fetchJsonFromDio() async {
  final dio = Dio();
  final response = await dio.get("url");
  if (response.statusCode == 200) {
    final data = response.data;
  }
}
