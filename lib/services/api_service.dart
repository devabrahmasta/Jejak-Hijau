



import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../core/constants/api_constants.dart';
import '../services/supabase_service.dart';


class ApiService {
  ApiService._() {
    _dio = _createDio();
  }

  static final ApiService _instance = ApiService._();
  static ApiService get instance => _instance;

  late final Dio _dio;


  Dio get dio => _dio;


  Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.fastApiBaseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );


    dio.interceptors.addAll([
      _authInterceptor(),
      if (kDebugMode) _logInterceptor(),
    ]);

    return dio;
  }



  InterceptorsWrapper _authInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        final session = SupabaseService.instance.currentSession;
        if (session != null) {
          options.headers['Authorization'] = 'Bearer ${session.accessToken}';
        }
        handler.next(options);
      },
      onError: (error, handler) async {

        if (error.response?.statusCode == 401) {
          try {
            final refreshed = await SupabaseService.instance.refreshSession();
            if (refreshed.session != null) {

              final opts = error.requestOptions;
              opts.headers['Authorization'] =
                  'Bearer ${refreshed.session!.accessToken}';
              final response = await dio.fetch(opts);
              return handler.resolve(response);
            }
          } catch (_) {

          }
        }
        handler.next(error);
      },
    );
  }


  LogInterceptor _logInterceptor() {
    return LogInterceptor(
      request: true,
      requestHeader: false,
      requestBody: true,
      responseHeader: false,
      responseBody: true,
      error: true,
      logPrint: (obj) => debugPrint('[ApiService] $obj'),
    );
  }



  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.get<T>(path, queryParameters: queryParameters, options: options);
  }

  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) {
    return _dio.post<T>(path, data: data, queryParameters: queryParameters, options: options);
  }

  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Options? options,
  }) {
    return _dio.put<T>(path, data: data, options: options);
  }

  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Options? options,
  }) {
    return _dio.delete<T>(path, data: data, options: options);
  }

  Future<Response<T>> patch<T>(
    String path, {
    dynamic data,
    Options? options,
  }) {
    return _dio.patch<T>(path, data: data, options: options);
  }
}
