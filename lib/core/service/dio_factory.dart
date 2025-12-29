import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:dio_cache_interceptor_hive_store/dio_cache_interceptor_hive_store.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:dio_http2_adapter/dio_http2_adapter.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart' as pp;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:tf_dio_cache/tf_dio_cache.dart';

import '../core.dart';

// Define a singleton class for DioFactory to manage Dio instances
class DioFactory {
  // private constructor as I don't want to allow creating an instance of this class
  // DioFactory._();

  static Dio? dio;

  // Private singleton instance of DioFactory

  static final DioFactory _singleton = DioFactory._internal();

  static SecurityContext? securityContext;

  // Factory constructor to return the singleton instance
  factory DioFactory() => _singleton;

  // Private constructor to initialize the Dio instance
  DioFactory._internal() {
    // Initialize the Dio instance when the singleton is created
    initializeDio();
  }

  static Future<Dio> initializeDio() async {
    if (dio == null) {
      dio = Dio();

      // await loadSSLCertificate();

      // Define default headers for the Dio instance
      final Map<String, String> defaultHeaders = {
        // Set the Content-Type header to application/json
        "Content-Type": ApiConstants.applicationJson,
        // Set the Accept header to application/json
        "Accept": ApiConstants.applicationJson,
        // Add the Authorization header if a user token is available
        /* if (AppVars.userToken != null)
          'Authorization': 'Bearer ${AppVars.userToken}', */
        // "language": language, // Commented out for now
      };

      dio!
        ..options = BaseOptions(
          baseUrl: ApiConstants.apiBaseUrl,
          headers: defaultHeaders,
          receiveTimeout: const Duration(
            milliseconds: ApiConstants.apiTimeOut,
          ),
          sendTimeout: const Duration(
            milliseconds: ApiConstants.apiTimeOut,
          ),
          connectTimeout: const Duration(
            milliseconds: ApiConstants.apiTimeOut,
          ),
        )
        ..httpClientAdapter = Http2Adapter(
          ConnectionManager(
            idleTimeout: const Duration(seconds: 10),
            onClientCreate: (_, config) =>
                config.onBadCertificate = (X509Certificate cert) => false,
          ),
        );

      addInterceptors();

      return dio!;
    } else {
      return dio!;
    }
  }

  static void addInterceptors() {
    errorInterceptor();
    loggerInterceptor();
    authInterceptor();
    cookieManagerInterceptor();
    // dioSmartRetryInterceptor();
    // dioCacheInterceptor();
    // cacheInterceptor();
  }

  static void errorInterceptor() {
    dio!.interceptors.add(
      InterceptorsWrapper(
        onResponse: (response, handler) {
          // Pass valid responses through.
          handler.next(response);
        },
        onError: (error, handler) {
          // Convert DioError into a Failure.
          final failure = ErrorHandler.handle(error).failure;

          // Wrap the Failure in a DioError to be compatible with handler.reject.
          final dioError = DioException(
            requestOptions: error.requestOptions,
            response: error.response,
            error: failure, // Attach your custom Failure object.
          );

          handler.reject(dioError); // Reject with the new DioError.
        },
      ),
    );
  }

  static void loggerInterceptor() {
    if (!kReleaseMode) {
      // Add the TalkerDioLogger interceptor to log requests and responses
      dio!.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
          maxWidth: 60,
        ),
        /*TalkerDioLogger(
          settings: const TalkerDioLoggerSettings(
            // Response logs including http - headers
            printResponseHeaders: true,
            // Request logs without http - headers
            printRequestHeaders: true,
          ),
        ),*/
      );
    }
  }

  static void cookieManagerInterceptor() {
    final cookieJar = CookieJar();
    dio!.interceptors.add(
      CookieManager(
        cookieJar,
      ),
    );
  }

  static void authInterceptor() {
    dio!.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          String? token = AppVars.userToken;
          if (token == null || token.isEmpty) {
            token = await CacheHelper.getSecuredString("accessToken");
            if (token != null && token.isNotEmpty) {
              AppVars.userToken = token;
            }
          }

          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    );
  }

  static void dioSmartRetryInterceptor() {
    dio!.interceptors.add(
      RetryInterceptor(
        dio: dio!,
        logPrint: print, // specify log function (optional)
        retryDelays: const [
          // set delays between retries (optional)
          Duration(seconds: 15), // wait 1 sec before first retry
          Duration(seconds: 30), // wait 2 sec before second retry
          Duration(seconds: 45), // wait 3 sec before third retry
        ],
      ),
    );
  }

  static void cacheInterceptor() {
    dio!.interceptors.add(DioCacheManager(CacheConfig(
      baseUrl: ApiConstants.apiBaseUrl,
      defaultMaxAge: const Duration(hours: 12),
      defaultMaxStale: const Duration(hours: 12),
    )).interceptor);
  }

  static void dioCacheInterceptor() {
    pp.getTemporaryDirectory().then(
      (dir) {
        final CacheStore cacheStore = HiveCacheStore(dir.path);

        final CacheOptions cacheOptions = CacheOptions(
          store: cacheStore,
          policy: CachePolicy.forceCache,
          maxStale: const Duration(hours: 12),
        );

        dio!.interceptors.add(
          DioCacheInterceptor(
            options: cacheOptions,
          ),
        );
      },
    );
  }

  static Future<void> loadSSLCertificate() async {
    try {
      final ByteData certificateData =
          await rootBundle.load("assets/certificates/crt.pem");
      final SecurityContext context = SecurityContext()
        ..setTrustedCertificatesBytes(certificateData.buffer.asUint8List());
      securityContext = context;
    } catch (error) {
      logE("Failed to load SSL certificate", error: error);
    }
  }
}
