part of 'login_bloc.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;
  const factory LoginState.authorized() = _Authorized;
  const factory LoginState.unAuthorized() = _UnAuthorized;
  const factory LoginState.otp() = _Otp;
  const factory LoginState.error(String message) = _Error;
}
