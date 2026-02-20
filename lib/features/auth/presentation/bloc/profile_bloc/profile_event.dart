part of 'profile_bloc.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.getProfileData() = _GetProfileData;
  const factory ProfileEvent.logOut() = _LogOut;
}
