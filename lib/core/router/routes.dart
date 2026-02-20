import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:test_bor_task/features/auth/presentation/bloc/login_bloc/login_bloc.dart';
import 'package:test_bor_task/features/auth/presentation/bloc/profile_bloc/profile_bloc.dart';
import 'package:test_bor_task/features/auth/presentation/pages/otp_page.dart';
import 'package:test_bor_task/features/auth/presentation/pages/phone_number_page.dart';
import 'package:test_bor_task/features/auth/presentation/pages/profile_page.dart';

part 'routes.g.dart';

part 'names/router_paths.dart';

@TypedGoRoute<RootRoute>(
  path: RouterPath.root,
  routes: <TypedRoute<RouteData>>[
    TypedShellRoute<AuthShellRoute>(
      routes: <TypedRoute<RouteData>>[
        TypedGoRoute<PhoneNumberPageRoute>(
          path: RouterPath.phoneNumber,
          routes: [TypedGoRoute<OtpPageRoute>(path: RouterPath.opt)],
        ),
        TypedGoRoute<ProfilePageRoute>(path: RouterPath.profile),
      ],
    ),
  ],
)
final class RootRoute extends GoRouteData with $RootRoute {
  const RootRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SizedBox.shrink();
}

final class AuthShellRoute extends ShellRouteData {
  const AuthShellRoute();

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget child) {
    return BlocProvider<LoginBloc>(
      create: (_) => LoginBloc()..add(LoginEvent.requestForAnonymousToken()),
      child: child,
    );
  }
}

class PhoneNumberPageRoute extends GoRouteData with $PhoneNumberPageRoute {
  const PhoneNumberPageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const PhoneNumberPage();
}

class OtpPageRoute extends GoRouteData with $OtpPageRoute {
  const OtpPageRoute({required this.phoneNumber});

  final String phoneNumber;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      OtpPage(phoneNumber: phoneNumber);
}

class ProfilePageRoute extends GoRouteData with $ProfilePageRoute {
  const ProfilePageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      BlocProvider(
        create: (context) =>
            ProfileBloc()..add(ProfileEvent.getProfileData()),
        child: const ProfilePage(),
      );
}
