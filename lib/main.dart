import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/home_cubit.dart';
import 'pages/home_page.dart';
import 'pages/onboarding_page.dart';
import 'storage/onboarding_storage.dart';

void main() async {
  // нужно, чтобы читать данные до запуска приложения
  WidgetsFlutterBinding.ensureInitialized();

  // читаем сохраненное значение
  bool isOnboardingViewed = await OnboardingStorage.isViewed();

  // передаем его в MyApp
  runApp(MyApp(isOnboardingViewed: isOnboardingViewed));
}

class MyApp extends StatelessWidget {
  final bool isOnboardingViewed;

  MyApp({required this.isOnboardingViewed});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // если онбординг уже смотрели, открываем главный экран
        home: isOnboardingViewed ? HomePage() : OnboardingPage(),
      ),
    );
  }
}