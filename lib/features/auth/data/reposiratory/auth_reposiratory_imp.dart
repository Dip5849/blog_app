import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/features/auth/data/sources/auth_data_source.dart';
import 'package:blog_app/features/auth/domain/reposiratory/auth_reposiratory.dart';
import 'package:fpdart/fpdart.dart';

class AuthReposiratoryImp implements AuthReposiratory {
  final AuthDataSource authDataSource;
  const AuthReposiratoryImp(this.authDataSource);

  @override
  Future<Either<Failures, String>> signin({
    required String email,
    required String password,
  }) {
    // TODO: implement signin
    throw UnimplementedError();
  }

  @override
  Future<Either<Failures, String>> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final userID = await authDataSource.signup(
        name: name,
        email: email,
        password: password,
      );

      return right(userID);
    } catch (e) {
      return left(Failures(e.toString()));
    }
  }
}
