import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:test_bor_task/core/di/injector.dart';
import 'package:test_bor_task/core/router/routes.dart';
import 'package:test_bor_task/core/storage/storage_service.dart';

final router = GoRouter(
  initialLocation: RouterPath.phoneNumber,
    routes: $appRoutes.first.routes,
    redirect: (BuildContext context, GoRouterState state) {
      final token = getIt.get<StorageService>().getValue(StorageKey.accessToken);
      final anonymToken = getIt.get<StorageService>().getValue(StorageKey.anonymAccessToken);
      final isLoggedIn = token != null && token.isNotEmpty;

      final isOnAuthPage = state.matchedLocation.startsWith('/phoneNumber');

      if (token != null) {
        return RouterPath.profile;
      }

      if (anonymToken != null && !isLoggedIn && isOnAuthPage) {
        return RouterPath.phoneNumber;
      }

      return null;
    }
);