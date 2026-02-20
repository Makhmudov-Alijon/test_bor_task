// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$rootRoute];

RouteBase get $rootRoute => GoRouteData.$route(
  path: '/root',
  factory: $RootRoute._fromState,
  routes: [
    ShellRouteData.$route(
      factory: $AuthShellRouteExtension._fromState,
      routes: [
        GoRouteData.$route(
          path: '/phone-number',
          factory: $PhoneNumberPageRoute._fromState,
          routes: [
            GoRouteData.$route(
              path: 'otp/:phoneNumber',
              factory: $OtpPageRoute._fromState,
            ),
          ],
        ),
        GoRouteData.$route(
          path: '/profile',
          factory: $ProfilePageRoute._fromState,
        ),
      ],
    ),
  ],
);

mixin $RootRoute on GoRouteData {
  static RootRoute _fromState(GoRouterState state) => const RootRoute();

  @override
  String get location => GoRouteData.$location('/root');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

extension $AuthShellRouteExtension on AuthShellRoute {
  static AuthShellRoute _fromState(GoRouterState state) =>
      const AuthShellRoute();
}

mixin $PhoneNumberPageRoute on GoRouteData {
  static PhoneNumberPageRoute _fromState(GoRouterState state) =>
      const PhoneNumberPageRoute();

  @override
  String get location => GoRouteData.$location('/phone-number');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $OtpPageRoute on GoRouteData {
  static OtpPageRoute _fromState(GoRouterState state) =>
      OtpPageRoute(phoneNumber: state.pathParameters['phoneNumber']!);

  OtpPageRoute get _self => this as OtpPageRoute;

  @override
  String get location => GoRouteData.$location(
    '/phone-number/otp/${Uri.encodeComponent(_self.phoneNumber)}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ProfilePageRoute on GoRouteData {
  static ProfilePageRoute _fromState(GoRouterState state) =>
      const ProfilePageRoute();

  @override
  String get location => GoRouteData.$location('/profile');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
