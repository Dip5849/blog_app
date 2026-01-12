import "package:blog_app/core/error/exceptions.dart";
import "package:supabase_flutter/supabase_flutter.dart";

abstract interface class AuthDataSource {
  Future<String> signup({
    required String name,
    required String email,
    required String password,
  });

  Future<String> signin({
    required String email,
    required String password,
  });
}



class AuthDataSourceImpl implements AuthDataSource {
  final SupabaseClient supabaseClient;
  AuthDataSourceImpl(this.supabaseClient);

  @override
  Future<String> signin({
    required String email,
    required String password,
  }) {
    // TODO: implement signin
    throw UnimplementedError();
  }

  @override
  Future<String> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
       final response = await supabaseClient.auth.signUp(
        password: password,
        email: email,
        data: {"name": name},
      );

      if (response.user == null){
        print("failed");
        throw ServerException("User registration failed");
      }

      return response.user!.id;
    } catch  (e) {
      throw ServerException(e.toString());
    }
  }
}
