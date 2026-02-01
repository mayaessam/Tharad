import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_state.dart';
import '../repository/profile_repository.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository _profileRepository;

  ProfileCubit({ProfileRepository? profileRepository})
      : _profileRepository = profileRepository ?? ProfileRepository(),
        super(ProfileInitial());

  Future<void> fetchProfile() async {
    emit(ProfileLoading());
    try {
      final profile = await _profileRepository.fetchProfile();
      emit(ProfileLoaded(profile));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }

  Future<void> updateProfile({
    required String username,
    required String email,
    String? password,
    String? newPassword,
    String? newPasswordConfirmation,
    File? image,
  }) async {
    emit(ProfileLoading());
    try {
      await _profileRepository.updateProfile(
        username: username,
        email: email,
        password: password,
        newPassword: newPassword,
        newPasswordConfirmation: newPasswordConfirmation,
        image: image,
      );
      emit(ProfileUpdated());

      await fetchProfile();
    } catch (e) {
      print('ProfileCubit Error: $e');
      emit(ProfileError(e.toString()));
    }
  }
}
