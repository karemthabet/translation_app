import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';





class DioClient {
  static final DioClient _instance = DioClient._internal();
  late Dio dio;

  factory DioClient() => _instance;

  DioClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://api.mymemory.translated.net/',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
  }
}

class TranslationService {
  final Dio _dio = DioClient().dio;

   Future<String?> translateText({
    required String text,
    required String fromLang,
    required String toLang,
  }) async {
    try {
      final response = await _dio.get(
        'get',
        queryParameters: {
          'q': text,
          'langpair': '$fromLang|$toLang',
        },
      );

      if (response.statusCode == 200) {
        final translatedText = response.data['responseData']['translatedText'];
        return translatedText;
      } else {
        throw Exception('Error: ${response.statusMessage}');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Translation error: $e');
      }
      return null;
    }
  }
}
