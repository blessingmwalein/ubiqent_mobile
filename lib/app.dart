import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'injection_container.dart';
import 'presentation/blocs/auth/auth_bloc.dart';
import 'presentation/blocs/auth/auth_event.dart';
import 'presentation/blocs/content/content_bloc.dart';
import 'presentation/blocs/device/device_bloc.dart';
import 'presentation/blocs/favorites/favorites_bloc.dart';
import 'presentation/blocs/home/home_bloc.dart';
import 'presentation/blocs/interests/interests_bloc.dart';
import 'presentation/blocs/profile/profile_bloc.dart';
import 'presentation/blocs/subscription/subscription_bloc.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'presentation/screens/auth/login_screen.dart';
import 'presentation/screens/auth/register_screen.dart';
import 'presentation/screens/profile/profile_selection_screen.dart';
import 'presentation/screens/profile/profile_management_screen.dart';
import 'presentation/screens/home/home_screen.dart';
import 'presentation/screens/content/movies_screen.dart';
import 'presentation/screens/content/shows_screen.dart';
import 'presentation/screens/content/skits_screen.dart';
import 'presentation/screens/content/afrimations_screen.dart';
import 'presentation/screens/content/real_estate_screen.dart';
import 'presentation/screens/search/search_screen.dart';
import 'presentation/screens/my_list/my_list_screen.dart';
import 'presentation/screens/account/account_screen.dart';

class UbiqEntApp extends StatelessWidget {
  const UbiqEntApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<AuthBloc>()..add(AuthCheckRequested()),
        ),
        BlocProvider(
          create: (_) => sl<ProfileBloc>(),
        ),
        BlocProvider(
          create: (_) => sl<InterestsBloc>(),
        ),
        BlocProvider(
          create: (_) => sl<FavoritesBloc>(),
        ),
        BlocProvider(
          create: (_) => sl<DeviceBloc>(),
        ),
        BlocProvider(
          create: (_) => sl<SubscriptionBloc>(),
        ),
        BlocProvider(
          create: (_) => sl<ContentBloc>(),
        ),
        BlocProvider(
          create: (_) => sl<HomeBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'UbiQ Entertainment',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark, // Default to dark theme
        home: const SplashScreen(),
        routes: {
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/profile-selection': (context) => const ProfileSelectionScreen(),
          '/profile-management': (context) => const ProfileManagementScreen(),
          '/home': (context) => const HomeScreen(),
          '/movies': (context) => const MoviesScreen(),
          '/shows': (context) => const ShowsScreen(),
          '/skits': (context) => const SkitsScreen(),
          '/afrimations': (context) => const AfrimationsScreen(),
          '/real-estate': (context) => const RealEstateScreen(),
          '/search': (context) => const SearchScreen(),
          '/my-list': (context) => const MyListScreen(),
          '/account': (context) => const AccountScreen(),
        },
      ),
    );
  }
}
