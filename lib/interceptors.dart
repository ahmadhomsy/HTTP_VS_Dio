import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';

// you must handle it manually — for example, by writing a custom function
void interceptorsHttp() async {
  final response = await http.get(Uri.parse("url"));
}

// You can intercept requests, responses, and errors easily.
void interceptorsDio() async {
  final dio = Dio();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        print("Request sent → ${options.path}");
        return handler.next(options);
      },
      onResponse: (response, handler) {
        print("Response received ← ${response.statusCode}");
        return handler.next(response);
      },
      onError: (error, handler) {
        print("Error occurred ⚠️ ${error.message}");
        return handler.next(error);
      },
    ),
  );
  final response = await dio.get("url");
}
