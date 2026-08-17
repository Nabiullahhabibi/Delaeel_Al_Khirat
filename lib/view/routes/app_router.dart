import 'package:flutter/material.dart';
import '../screens/book_page_detail_screen.dart';
import '../screens/book_pages_screen.dart';
import '../screens/root_shell.dart';
import '../screens/splash_screen.dart';
import 'app_routes.dart';
import 'route_args.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRoutes.root:
        return MaterialPageRoute(builder: (_) => const RootShell());
      case AppRoutes.bookPages:
        final args = settings.arguments as BookPagesArgs;
        return MaterialPageRoute(
          builder: (_) => BookPagesScreen(book: args.book),
        );
      case AppRoutes.bookPageDetail:
        final args = settings.arguments as BookPageDetailArgs;
        return MaterialPageRoute(
          builder:
              (_) => BookPageDetailScreen(bookId: args.bookId, page: args.page),
        );
      default:
        return MaterialPageRoute(builder: (_) => const RootShell());
    }
  }
}
