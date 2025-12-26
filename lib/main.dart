import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Import Core
import 'core/dio_client.dart';
import 'core/app_router.dart';

// Import Auth
import 'mvc/auth/data/auth_repository.dart';
import 'mvc/auth/data/auth_storage.dart';
import 'mvc/auth/bloc/auth_bloc.dart';
import 'mvc/auth/view/login_page.dart';

// Import Posts
import 'mvc/posts/data/post_repository.dart';
import 'mvc/posts/bloc/post_bloc.dart';

void main() {
  // Pastikan inisialisasi ini benar
  final dioClient = DioClient();
  final authStorage = AuthStorage();
  final authRepository = AuthRepository(dioClient);
  final postRepository = PostRepository(dioClient);

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider.value(value: postRepository),
        RepositoryProvider.value(value: authStorage),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(
              authRepository: authRepository,
              authStorage: authStorage,
            )..add(const AuthCheckRequested()),
          ),
          BlocProvider(
            create: (context) => PostBloc(postRepository),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter MVC BLoC',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: Colors.blue,
      ),
      // Ini yang tadi merah, pastikan nama class-nya AppRouters
      onGenerateRoute: AppRouters.generateRoute,
      // Pastikan LoginPage sudah terimport
      initialRoute: LoginPage.routeName,
    );
  }
}