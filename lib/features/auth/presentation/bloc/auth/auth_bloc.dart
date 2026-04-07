import 'package:event_tap/core/cache/cache_helper.dart';
import 'package:event_tap/features/auth/data/model/user_model.dart';
import 'package:event_tap/features/auth/domain/usecases/login_use_case.dart';
import 'package:event_tap/features/auth/domain/usecases/register_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required CacheHelper cacheHelper,
  })  : _loginUseCase = loginUseCase,
        _registerUseCase = registerUseCase,
        _cacheHelper = cacheHelper,
        super(const AuthChecking()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthLoginSubmitted>(_onAuthLoginSubmitted);
    on<AuthRegisterSubmitted>(_onAuthRegisterSubmitted);
    add(const AuthCheckRequested());
  }

  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final CacheHelper _cacheHelper;

  UserModel _userFromCache() {
    return UserModel(
      id: _cacheHelper.getUserId(),
      name: _cacheHelper.getUserName(),
      email: _cacheHelper.getUserEmail(),
      apiToken: _cacheHelper.getToken(),
    );
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthChecking());
    if (_cacheHelper.hasToken()) {
      emit(AuthAuthenticated(_userFromCache()));
    } else {
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onAuthLoginSubmitted(
    AuthLoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _loginUseCase(event.email, event.password);
    await result.fold(
      (failure) async {
        emit(AuthFailure(failure.message));
        emit(const AuthUnauthenticated());
      },
      (user) async {
        if (user.apiToken != null) {
          await _cacheHelper.saveUserData(
            token: user.apiToken!,
            userId: user.id,
            email: user.email,
            name: user.name,
          );
        }
        emit(AuthAuthenticated(user));
      },
    );
  }

  Future<void> _onAuthRegisterSubmitted(
    AuthRegisterSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _registerUseCase(
      event.fullName,
      event.password,
      event.cpassword,
      event.birthDate,
      event.email,
      event.sex,
    );
    await result.fold(
      (failure) async {
        emit(AuthFailure(failure.message));
        emit(const AuthUnauthenticated());
      },
      (user) async {
        if (user.apiToken != null) {
          await _cacheHelper.saveUserData(
            token: user.apiToken!,
            userId: user.id,
            email: user.email,
            name: user.name,
          );
        }
        emit(AuthAuthenticated(user));
      },
    );
  }
}
