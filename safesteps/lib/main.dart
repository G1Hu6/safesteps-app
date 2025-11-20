import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:safesteps/controller/user_controller.dart';
import 'package:safesteps/model/user_model.dart';
import 'package:safesteps/providers/user_provider.dart';
import 'package:safesteps/services/notification_service.dart';
import 'package:safesteps/utils/theme.dart';
import 'package:safesteps/view/init_screen.dart';
import 'package:safesteps/view/pages/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await supabase.Supabase.initialize(
    url: 'https://pfbryebhxcsbacvdxlte.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBmYnJ5ZWJoeGNzYmFjdmR4bHRlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDk3MjIwNTgsImV4cCI6MjA2NTI5ODA1OH0.04dYwWStSpb2JqFhSbanlJi8SLrA60YqkI-hRt-hqmg',
  );
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {

  @override
  void initState() {
    super.initState();
    _initializeFcm();
  }

  Future<void> _initializeFcm() async {
    final fcmService = await ref.read(fcmNotificationServiceProvider);
    await fcmService.initialize(context);
  }
  
  UserModel? userModel;

  void getData(WidgetRef ref, User data) async {
    userModel =
        await ref.watch(userControllerProvider).getUserData(data.uid).first;
    ref.read(userProvider.notifier).update((state) => userModel);
    log("APP$userModel");
  }
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: MyThemeData.lightTheme,
      //darkTheme: MyThemeData.darkTheme,
      themeMode: ThemeMode.light,
      home: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              getData(ref, snapshot.data!);
              return const InitScreen();
            }
            return const SplashScreen();
          }),
    );
  }
}
