import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/splash/splash_screen.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       // theme: AppTheme.darkTheme,
//       home: const SplashScreen(),
//     );
//   }
// }
// import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// import 'core/theme/app_theme.dart';
// import 'screens/splash/splash_screen.dart';

import 'bloc/movie/movie_bloc.dart';
import 'services/movie_service.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [BlocProvider(create: (_) => MovieBloc(MovieService()))],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}
