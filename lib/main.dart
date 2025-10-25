import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:kingprice/firebase_options.dart';
import 'package:kingprice/auth/login.dart';
import 'package:kingprice/home/bloc/home_bloc.dart';
import 'package:kingprice/theme/dark_theme.dart';
import 'package:kingprice/theme/light_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(BlocProvider(create: (_) => HomeBloc(), child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        ThemeData themeData = lightTheme;

        if (state is HomeLoadedState) {
          themeData = state.isDark ? darkTheme : lightTheme;
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Pokemon App',
          theme: themeData,
          home: const Login(),
        );
      },
    );
  }
}
