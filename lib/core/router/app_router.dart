import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lintas/features/auth/presentation/pages/login_page.dart';
import 'package:lintas/features/auth/presentation/pages/register_page.dart';
import 'package:lintas/features/home/presentation/pages/news_detail_page.dart';
import 'package:lintas/features/home/presentation/pages/home_page.dart';
import 'package:lintas/features/profile/presentation/pages/edit_profile_page.dart';
import 'package:lintas/features/main/presentation/pages/main_wrapper.dart';
import 'package:lintas/features/notification/presentation/pages/notification_page.dart';
import 'package:lintas/features/profile/presentation/pages/profile_page.dart';
import 'package:lintas/features/profile/presentation/pages/privacy_security_page.dart';
import 'package:lintas/features/profile/presentation/pages/change_password_page.dart';
import 'package:lintas/features/profile/presentation/pages/help_support_page.dart';
import 'package:lintas/features/save/presentation/pages/save_page.dart';
import 'package:lintas/features/search/presentation/pages/search_page.dart';
import 'package:lintas/features/splash/presentation/pages/splash_page.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashPage()),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainWrapper(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/search',
              builder: (context, state) => const SearchPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/save',
              builder: (context, state) => const SavePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfilePage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/news-detail',
      builder: (context, state) => const NewsDetailPage(),
    ),
    GoRoute(
      path: '/edit-profile',
      builder: (context, state) => const EditProfilePage(),
    ),
    GoRoute(
      path: '/notification',
      builder: (context, state) => const NotificationPage(),
    ),
    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: '/privacy-security',
      builder: (context, state) => const PrivacySecurityPage(),
    ),
    GoRoute(
      path: '/change-password',
      builder: (context, state) => const ChangePasswordPage(),
    ),
    GoRoute(
      path: '/help-support',
      builder: (context, state) => const HelpSupportPage(),
    ),
  ],
);
