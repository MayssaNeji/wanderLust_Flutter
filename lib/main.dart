import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:wanderlust_app/screens/home_screen.dart';
import 'package:wanderlust_app/screens/login_screen.dart';
import 'package:wanderlust_app/screens/signup_screen.dart';
import 'package:wanderlust_app/screens/splash_screen.dart';
import 'package:wanderlust_app/screens/welcome_screen.dart';
import 'package:wanderlust_app/services/auth_service.dart';
import 'package:wanderlust_app/services/favorites_provider.dart';
import 'package:wanderlust_app/services/booking_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // IMPORTANT: The user must ensure Firebase is configured.
  // We use the default options, but users may need to run 'flutterfire configure'
  // or manually place google-services.json.
  await Firebase.initializeApp();

  runApp(const WanderlustApp());
}

class WanderlustApp extends StatelessWidget {
  const WanderlustApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
      ],
      child: MaterialApp(
        title: 'Wanderlust',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.teal,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
          textTheme: GoogleFonts.poppinsTextTheme(),
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/welcome': (context) => const WelcomeScreen(),
          '/login': (context) => const LoginScreen(),
          '/signup': (context) => const SignUpScreen(),
          '/home': (context) => const HomeScreen(),
        },
      ),
    );
  }
}
