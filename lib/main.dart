import 'package:event_tap/core/bloc/app_bloc_observer.dart';
import 'package:event_tap/core/di/injection_container.dart';
import 'package:event_tap/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:event_tap/features/auth/presentation/pages/auth_check_page.dart';
import 'package:event_tap/features/favorites/presentation/bloc/favorite_bloc.dart';
import 'package:event_tap/features/followers/presentation/bloc/followers_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/Categories/categories_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/Notifications/notifications_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/PrivateEvents/private_events_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/PublicEvents/public_events_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await init();
  runApp(const EventTapApp());
}

class EventTapApp extends StatelessWidget {
  const EventTapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => sl<AuthBloc>()),
        BlocProvider<PublicEventsBloc>(create: (_) => sl<PublicEventsBloc>()),
        BlocProvider<PrivateEventsBloc>(create: (_) => sl<PrivateEventsBloc>()),
        BlocProvider<CategoriesBloc>(create: (_) => sl<CategoriesBloc>()),
        BlocProvider<FavoriteBloc>(create: (_) => sl<FavoriteBloc>()),
        BlocProvider<FollowersBloc>(create: (_) => sl<FollowersBloc>()),
        BlocProvider<NotificationsBloc>(create: (_) => sl<NotificationsBloc>()),
        BlocProvider<FollowersBloc>(create: (_) => sl<FollowersBloc>()),
      ],
      child: MaterialApp(
        title: 'Event Tap',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6B4EE6),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          inputDecorationTheme: const InputDecorationTheme(filled: true),
        ),
        home: const AuthCheckPage(),
      ),
    );
  }
}
