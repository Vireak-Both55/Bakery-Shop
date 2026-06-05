import 'package:bakery_shop/feature/cores/constants/api_contant.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiDio {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiContant.bakongUrl,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      validateStatus: (status) => status != null && status < 500,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${ApiContant.khqrToken}",
        "User-Agent": "Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36",
      },
    ),
  );
  Dio get apiDio => _dio;
}
