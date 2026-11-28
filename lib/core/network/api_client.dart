import 'dart:convert';

import 'package:dio/dio.dart';

import 'package:mehngai_tracker/core/config/api_config.dart';
import 'package:mehngai_tracker/core/network/api_exception.dart';

/// REST client. Poori app mein sirf yehi Dio istemal karta hai.
class ApiClient {
  ApiClient()
      : _dio = Dio(
          BaseOptions(
            connectTimeout: ApiConfig.timeout,
            receiveTimeout: ApiConfig.timeout,
            // raw.githubusercontent.com JSON ko text/plain bhejta hai,
            // is liye pehle text lete hain phir khud jsonDecode karte hain.
            responseType: ResponseType.plain,
            headers: const {'Accept': 'application/json'},
          ),
        );

  final Dio _dio;

  Future<Map<String, dynamic>> getJson(String url) async {
    try {
      final res = await _dio.get<String>(url);
      final body = res.data;
      if (body == null || body.trim().isEmpty) {
        throw const ApiException('Server ne khali jawab diya');
      }
      final decoded = jsonDecode(body);
      if (decoded is! Map<String, dynamic>) {
        throw const ApiException('Data ka format sahi nahi');
      }
      return decoded;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    } on FormatException {
      throw const ApiException('Data ka format sahi nahi');
    }
  }
}
