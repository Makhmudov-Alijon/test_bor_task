import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:test_bor_task/core/di/injector.dart';
import 'package:test_bor_task/core/storage/storage_service.dart';
import 'package:test_bor_task/features/auth/domain/repositories/auth_repository.dart';

part 'login_event.dart';

part 'login_state.dart';

part 'login_bloc.freezed.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final _repository = getIt.get<AuthRepository>();
  final _storage = getIt.get<StorageService>();
  LoginBloc() : super(const LoginState.initial()) {
    on<_RequestForAnonymousToken>(_requestForAnonymousToken);
    on<_RequestForCode>(_requestForCode);
    on<_Login>(_login);
  }

  Future<void> _requestForAnonymousToken(
    _RequestForAnonymousToken event,
    Emitter<LoginState> emit,
  ) async {
    try {
     final tokenModel = await _repository.requestForAnonymousToken();
      if(tokenModel.refreshToken != null){
        await _storage.setValue(StorageKey.anonymRefreshToken, tokenModel.refreshToken!);
        await _storage.setValue(StorageKey.anonymAccessToken, tokenModel.token!);
      }
    } catch (e) {
      emit(LoginState.error(_messageFromException(e)));
    }
  }

  Future<void> _requestForCode(
    _RequestForCode event,
    Emitter<LoginState> emit,
  ) async {
    try {
      final anonymousToken = await _repository.requestForCode(
        phoneNumber: event.phoneNumber,
      );
      if (anonymousToken) {
        emit(const LoginState.otp());
      }
    } catch (e) {
      emit(LoginState.error(_messageFromException(e)));
    }
  }

  Future<void> _login(_Login event, Emitter<LoginState> emit) async {
    try {
      final tokenModel = await _repository.login(
        phoneNumber: event.phoneNumber,
        code: event.code
      );
      if(tokenModel.refreshToken != null){
        await _storage.setValue(StorageKey.refreshToken, tokenModel.refreshToken!);
        await _storage.setValue(StorageKey.accessToken, tokenModel.token!);
      }

      emit(const LoginState.authorized());

    } catch (e) {
      emit(LoginState.error(_messageFromException(e)));
    }
  }

  String _messageFromException(Object e) {
    if (e is DioException) {
      final data = e.response?.data;
      if (data is Map<String, dynamic>) {
        final errors = data['errors'];
        if (errors is List && errors.isNotEmpty) {
          final first = errors.first;
          if (first is Map && first['message'] != null) {
            return first['message'] as String;
          }
        }
        if (data['message'] != null) return data['message'] as String;
      }
      return e.message ?? e.type.name;
    }
    return e.toString();
  }
}
