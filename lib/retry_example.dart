import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';

// - No built-in retry mechanism.
// - You must manually implement retry logic using loops or custom functions.
// - Example below retries the request up to 3 times in case of failure.
Future fetchDataWithRetryHttp() async {
  int attempt = 0;
  int retries = 3;
  while (attempt < retries) {
    attempt++;
    try {
      final response = http.get(Uri.parse("url"));
      return;
    } catch (e) {}
  }
}

// - Supports automatic retry via external interceptors like `dio_smart_retry`.
// - You can define retry conditions, number of retries, and delay between attempts.
// - Cleaner and more maintainable than manual retry loops.
void fetchDataWithRetryDio() async {
  final dio = Dio();
  dio.interceptors.add(
    RetryInterceptor(dio: dio, retryDelays: [Duration(seconds: 2)]),
  );
  await dio.get("url");
}
