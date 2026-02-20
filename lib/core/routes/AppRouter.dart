import 'package:go_router/go_router.dart';

import '../../ui/screens/PostListScreen.dart';
class AppRouter {
  static const posts = '/';

  static final router = GoRouter(
    initialLocation: posts,
    routes: [
      GoRoute(
        path: posts,
        builder: (context, state) => const PostListScreen(),
      ),
    ],
  );
}