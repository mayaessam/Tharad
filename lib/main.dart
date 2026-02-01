import 'dart:ui' as ui;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/cache/hive_init.dart';
import 'core/cache/cache_service.dart';
import 'features/auth/presentation/screens/login_screen.dart';
import 'features/auth/presentation/screens/register_screen.dart';
import 'features/auth/presentation/screens/otp_screen.dart';
import 'features/home/presentation/screens/home_screen.dart';
import 'features/profile/presentation/screens/profile_screen.dart';
import 'features/auth/presentation/screens/success_screen.dart';
import 'features/auth/viewmodel/auth_cubit.dart';
import 'features/profile/viewmodel/profile_cubit.dart';
import 'features/auth/repository/auth_repository.dart';
import 'features/profile/repository/profile_repository.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await HiveInit.init();
  
  final token = await CacheService.getToken();

  final initialRoute = token != null ? '/home_screen' : '/login_screen';
  //final initialRoute = '/register_screen';

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MyApp(initialRoute: initialRoute),
    ),

  );
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  const MyApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => AuthRepository()),
        RepositoryProvider(create: (_) => ProfileRepository()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        child: MaterialApp(
          theme: ThemeData(
            scaffoldBackgroundColor: const Color(0xFFFFFFFF),

          ),
          locale: context.locale,
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
          debugShowCheckedModeBanner: false,
          builder: (context, child) {
            final isArabic = context.locale.languageCode == 'en';

            return Directionality(
              textDirection:
              isArabic ? ui.TextDirection.rtl
                : ui.TextDirection.ltr,
              child: child!,
            );
          },
          initialRoute: initialRoute,
          routes: {
            '/success_screen': (_) => const SuccessScreen(),
            '/login_screen': (context) => BlocProvider(
              create: (_) => AuthCubit(authRepository: context.read<AuthRepository>()),
              child: const LoginScreen(),
            ),
            '/register_screen': (context) => BlocProvider(
              create: (_) => AuthCubit(authRepository: context.read<AuthRepository>()),
              child: const RegisterScreen(),
            ),
            '/otp_screen': (context) => BlocProvider(
              create: (_) => AuthCubit(authRepository: context.read<AuthRepository>()),
              child: const OtpScreen(),
            ),
            '/home_screen': (_) => const HomeScreen(),
            '/profile_screen': (context) => BlocProvider(
              create: (_) => ProfileCubit(profileRepository: context.read<ProfileRepository>())..fetchProfile(),
              child: const ProfileScreen(),
            ),

          },
        ),
      ),
    );
  }
}
