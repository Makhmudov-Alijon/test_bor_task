import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:test_bor_task/core/di/injector.dart';
import 'package:test_bor_task/core/storage/storage_service.dart';
import 'package:test_bor_task/features/auth/domain/models/profile_model/profile_model.dart';
import 'package:test_bor_task/features/auth/domain/repositories/auth_repository.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final _repository = getIt.get<AuthRepository>();
  final _storage = getIt.get<StorageService>();

  ProfileBloc() : super(const ProfileState()) {
    on<_GetProfileData>(_getProfileData);
    on<_LogOut>(_logOut);
  }

  Future<void> _getProfileData(
    _GetProfileData event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final profile = await _repository.profile();
      emit(state.copyWith(
        profileData: profile,
        isLoading: false,
        errorMessage: null,
      ));
    } catch (e, _) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _logOut(_LogOut event, Emitter<ProfileState> emit) async {
    await _storage.removeValue(StorageKey.accessToken);
    await _storage.removeValue(StorageKey.refreshToken);
    emit(state.copyWith(loggedOut: true));
  }
}
