import 'dart:io';

import 'package:dio/dio.dart';
import 'package:test_bor_task/core/di/injector.dart';
import 'package:test_bor_task/core/storage/storage_service.dart';

final class PublicTokenInterceptor extends InterceptorsWrapper {

  final _storage = getIt.get<StorageService>();
  RequestOptions updateToken({
    required RequestOptions previous,
    required String? token,
  }) {
    final previousData = previous.data;
    return previous.copyWith(
      data: previousData is FormData ? previousData.clone() : previousData,
      headers: {
        ...previous.headers,
        if (token != null) HttpHeaders.authorizationHeader: 'Bearer $token',
      },
    );
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = _storage.getValue(StorageKey.anonymAccessToken);
    final newOptions = updateToken(previous: options, token: token);
    handler.next(newOptions);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      try {
        // final token = await tokenService.refreshToken();
        // final refreshedResponse = await client.fetch(
        //   updateToken(
        //     previous: err.requestOptions,
        //     token: token.access,
        //   ),
        // );
        handler.next(err);
      } catch (e) {
        handler.next(
          e is DioException
              ? e
              : DioException(
                  requestOptions: err.requestOptions,
                  response: Response(
                    requestOptions: err.requestOptions,
                    statusCode: 600,
                  ),
                ),
        );
      }
    } else {
      handler.next(err);
    }
  }
}
