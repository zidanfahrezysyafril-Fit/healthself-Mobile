import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/onboarding_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';

import '../../features/home/presentation/screens/main_layout_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/ai_chat/presentation/screens/ai_chat_screen.dart';
import '../../features/mood/presentation/screens/mood_screen.dart';
import '../../features/article/presentation/screens/article_screen.dart';
import '../../features/article/presentation/screens/article_detail_screen.dart';
import '../../features/article/presentation/screens/bookmarked_articles_screen.dart';
import '../../features/article/domain/entities/article_entity.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
final GlobalKey<NavigatorState> _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final GlobalKey<NavigatorState> _chatNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'chat');
final GlobalKey<NavigatorState> _moodNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'mood');
final GlobalKey<NavigatorState> _articleNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'article');
final GlobalKey<NavigatorState> _profileNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'profile');

final goRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainLayoutScreen(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          navigatorKey: _homeNavigatorKey,
          routes: [
            GoRoute(
              path: '/dashboard',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _chatNavigatorKey,
          routes: [
            GoRoute(
              path: '/chat',
              builder: (context, state) => const AiChatScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _moodNavigatorKey,
          routes: [
            GoRoute(
              path: '/mood',
              builder: (context, state) => const MoodScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _articleNavigatorKey,
          routes: [
            GoRoute(
              path: '/artikel',
              builder: (context, state) => const ArticleScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          navigatorKey: _profileNavigatorKey,
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/article/bookmarks',
      builder: (context, state) => const BookmarkedArticlesScreen(),
    ),
    GoRoute(
      path: '/article/:id',
      builder: (context, state) {
        final article = state.extra as ArticleEntity;
        return ArticleDetailScreen(article: article);
      },
    ),
  ],
);
