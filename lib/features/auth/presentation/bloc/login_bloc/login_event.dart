part of 'login_bloc.dart';

@freezed
class LoginEvent with _$LoginEvent {
  const factory LoginEvent.requestForAnonymousToken() = _RequestForAnonymousToken;
  const factory LoginEvent.requestForCode({required String phoneNumber}) = _RequestForCode;
  const factory LoginEvent.login({required String phoneNumber,required String code}) = _Login;
}
