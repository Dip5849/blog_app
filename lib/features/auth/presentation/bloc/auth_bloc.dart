import 'package:blog_app/features/auth/domain/usecases/user_signup.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignup _userSignup;

  AuthBloc({
    required UserSignup usersignup
  }): _userSignup = usersignup,  
      super(AuthInitial()) {
    on<AuthSignUp>((event, emit) async {
      final response = await _userSignup(
        UserSignupParams(
          email: event.email,
          name: event.name,
          password: event.password
        )
      );

      response.fold(
        (failure) => emit(AuthFailure(failure.message)),
        (success) => emit(AuthSuccess(success))
      );
    });
  }
}
