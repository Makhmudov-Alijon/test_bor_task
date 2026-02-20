part of '../routes.dart';

abstract final class RouterPath {
  static const root = '/root';
  static const phoneNumber = '/phone-number';
  static const opt = 'otp/:phoneNumber';
  static const profile = '/profile';
}
