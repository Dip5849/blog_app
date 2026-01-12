import 'package:blog_app/core/env/secrets.dart';
import 'package:blog_app/features/auth/data/reposiratory/auth_reposiratory_imp.dart';
import 'package:blog_app/features/auth/data/sources/auth_data_source.dart';
import 'package:blog_app/features/auth/domain/reposiratory/auth_reposiratory.dart';
import 'package:blog_app/features/auth/domain/usecases/user_signup.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final serviceLocator = GetIt.instance;



Future<void> initDependencies() async {

  final supabase = await Supabase.initialize(
    anonKey: Secrets.supabaseAnnokey,
    url: Secrets.supabaseUrl,
  );

  serviceLocator.registerLazySingleton(
    () => supabase.client
  ) ;

  _initAuth();
}

void _initAuth() {

  serviceLocator.registerFactory<AuthDataSource>(
    () => AuthDataSourceImpl(
      serviceLocator(),
    )
  );

   serviceLocator.registerFactory<AuthReposiratory>(
    () => AuthReposiratoryImp(
      serviceLocator(),
    )
  );

  serviceLocator.registerFactory(
    () => UserSignup(
      serviceLocator<AuthReposiratory>()
    )
  );

  serviceLocator.registerLazySingleton(
    () => AuthBloc(usersignup: serviceLocator())
  );


}