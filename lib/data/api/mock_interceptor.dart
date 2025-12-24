import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

class MockInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.path.contains('/triage')) {
      await Future.delayed(const Duration(milliseconds: 1000));

      try {
        final jsonString = await rootBundle.loadString(
          'assets/test_response.json',
        );
        final Map<String, dynamic> data = jsonDecode(jsonString);

        handler.resolve(
          Response(requestOptions: options, data: data, statusCode: 200),
        );
      } catch (e) {
        handler.reject(
          DioException(
            requestOptions: options,
            error: 'Failed to load mock data: $e',
          ),
        );
      }
    } else {
      handler.next(options);
    }
  }
}
