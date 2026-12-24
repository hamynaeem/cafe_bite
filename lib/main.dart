import 'package:cafe_bite/bottom/bottom.dart';
import 'package:cafe_bite/firebase_options.dart';
import 'package:cafe_bite/pages/login/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  } catch (e) {
    // If Firebase web options are not configured (common when not running FlutterFire CLI),
    // avoid crashing the whole app so the UI can be tested. Firebase features will be unavailable.
    final msg = e.toString();
    if (kIsWeb && msg.contains('DefaultFirebaseOptions have not been configured for web')) {
      // Log a concise warning and continue without Firebase on web.
      // Developers should run `flutterfire configure` to generate proper web config.
      // ignore: avoid_print
      print('Warning: Firebase web options not configured — continuing without Firebase.');
    } else {
      rethrow;
    }
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Cafe Bite',
      theme: ThemeData.light().copyWith(
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {TargetPlatform.android: ZoomPageTransitionsBuilder()},
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: Bottom(),
    );
  }
}
