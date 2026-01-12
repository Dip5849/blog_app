import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/core/usercase/usercases.dart';
import 'package:blog_app/features/auth/domain/reposiratory/auth_reposiratory.dart';
import 'package:fpdart/src/either.dart';

class UserSignup implements Usercases<String, UserSignupParams>{

  final AuthReposiratory authReposiratory;
  const UserSignup(this.authReposiratory);

  @override
  Future<Either<Failures, String>> call(UserSignupParams params)async{
    return await authReposiratory.signup(name: params.name, email: params.email, password: params.password);
  }

}

class UserSignupParams {
  final String name;
  final String email;
  final String password;

  UserSignupParams({
    required this.name,
    required this.email,
    required this.password,
  });
}