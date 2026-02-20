part of 'profile_bloc.dart';

@freezed
class ProfileState with _$ProfileState {
  const ProfileState._();

  const factory ProfileState({
    ProfileModel? profileData,
    @Default(false) bool isLoading,
    String? errorMessage,
    @Default(false) bool loggedOut,
  }) = _ProfileState;

  @override
  String? get errorMessage => null;

  @override
  bool get isLoading => false;

  @override
  bool get loggedOut => false;

  @override
  ProfileModel? get profileData => null;
}