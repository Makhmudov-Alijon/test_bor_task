import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:test_bor_task/core/constants/network_constants.dart';
import 'package:test_bor_task/core/di/injector.dart';
import 'package:test_bor_task/core/di/injector_names.dart';
import 'package:test_bor_task/core/hosts/endpoints.dart';
import 'package:test_bor_task/core/interceptors/public_token_interceptor.dart';
import 'package:test_bor_task/core/interceptors/token_interceptor.dart';

@module
abstract class NetworkModule {
  @lazySingleton
  Dio buildClient(Endpoints endpoints) {
    final client = Dio(
      BaseOptions(
        connectTimeout: NetworkConstants.connectTimeout,
        receiveTimeout: NetworkConstants.receiveTimeout,
        // sendTimeout: Duration(seconds: 10),
        baseUrl: endpoints.baseUrl,
      ),
    )..interceptors.addAll([
      TokenInterceptor(),
    ]);
    return client;
  }

  @lazySingleton
  @Named(InjectorNames.publicClient)
  Dio buildPublicClient(Endpoints endpoints) => Dio(
    BaseOptions(
      connectTimeout: NetworkConstants.connectTimeout,
      receiveTimeout: NetworkConstants.receiveTimeout,
      // sendTimeout: Duration(seconds: 10),
      baseUrl: endpoints.baseUrl,
    ),
  )..interceptors.addAll([
    PublicTokenInterceptor(),
  ]);
}
