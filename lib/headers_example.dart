import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';

// - You need to manually attach headers (like Authorization) with each request.
void handlingHeadersHttp() async {
  final response = await http.get(
    Uri.parse("url"),
    headers: {"Authorization": "Barer Your_Token"},
  );
}

// - You can set global headers once (e.g., dio.options.headers), and they apply to all requests.
void handlingHeadersDio() async {
  final dio = Dio();
  dio.options.headers["Authorization"] = "Barer Your_Token";
  final response = await dio.get("url");
}
