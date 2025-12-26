import 'package:flutter/material.dart';

// Import semua halaman (Pastikan path folder benar)
import '../mvc/auth/view/login_page.dart';
import '../mvc/auth/view/register_page.dart';
import '../mvc/posts/view/post_page.dart';
import '../mvc/posts/view/post_form_page.dart';
import '../mvc/posts/view/post_detail_page.dart';
import '../mvc/posts/data/post_model.dart';

class AppRouters {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // 1. ROUTE LOGIN
      case LoginPage.routeName:
        return MaterialPageRoute(
          builder: (_) => const LoginPage(),
        );

      // 2. ROUTE REGISTER
      case RegisterPage.routeName:
        return MaterialPageRoute(
          builder: (_) => const RegisterPage(),
        );

      // 3. ROUTE DAFTAR POSTS
      case PostPage.routeName:
        return MaterialPageRoute(
          builder: (_) => const PostPage(),
        );

      // 4. ROUTE TAMBAH/FORM POST
      case PostFormPage.routeName:
        return MaterialPageRoute(
          builder: (_) => const PostFormPage(),
        );

      // 5. ROUTE DETAIL POST (Membutuhkan data PostModel)
      case PostDetailPage.routeName:
        if (settings.arguments is PostModel) {
          final post = settings.arguments as PostModel;
          return MaterialPageRoute(
            builder: (_) => PostDetailPage(post: post),
          );
        }
        return _errorRoute();

      // DEFAULT JIKA ROUTE TIDAK DITEMUKAN
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Halaman tidak ditemukan!')),
      ),
    );
  }
}