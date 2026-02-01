import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/auth_repository.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;

  AuthCubit({AuthRepository? authRepository})
      : _authRepository = authRepository ?? AuthRepository(),
        super(AuthInitial());

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());

    try {
      final result = await _authRepository.login(email: email, password: password);
      
      if (result['status'] == 'success') {
        emit(AuthSuccess());
      } else {
        emit(AuthError(result['message'] ?? 'login_error'));
      }
      
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> register({
    required String username,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? imagePath,
  }) async {
    emit(AuthLoading());

    try {
      await _authRepository.register(
        username: username,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        imagePath: imagePath,
      );

      emit(AuthOtpRequired(email: email));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> verifyOtp({required String otp, required String email}) async {
    emit(AuthLoading());
    try {
      await _authRepository.verifyOtp(otp: otp, email: email);
      // Verify success -> Go to Login (AuthVerified)
      emit(AuthVerified());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}