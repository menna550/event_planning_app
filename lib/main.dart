import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/firebase_options.dart';
import 'package:event_planning_app/screens/bottom_nav_bar_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final pref = await SharedPreferences.getInstance();
  bool seenOnboarding = pref.getBool('seenOnboarding') ?? false;
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  // await FirebaseFirestore.instance.disableNetwork();
  runApp(MyApp(
    seenOnboarding: seenOnboarding,
  ));
}

class MyApp extends StatelessWidget {
  final bool seenOnboarding;
  const MyApp({super.key, required this.seenOnboarding});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //localization
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale('en'),
      //_____________
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        canvasColor: AppColors.mainDarkColor,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: AppColors.purpleColor,
              foregroundColor: AppColors.whiteColor,
              textStyle: AppTextStyle.medium20,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16))),
        ),
        scaffoldBackgroundColor: AppColors.mainDarkColor,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: seenOnboarding
          ? AppRoutes.loginScreen
          : AppRoutes.onBoardingSettingScreen,
      routes: {
        AppRoutes.onBoardingSettingScreen: (context) =>
            const OnboardingSettingScreen(),
        AppRoutes.onboardingScreen: (context) => const OnboardingScreen(),
        AppRoutes.homeRouteName: (context) => const HomeScreen(),
        AppRoutes.loginScreen: (context) => const LoginScreen(),
        AppRoutes.registerScreen: (context) => const RegisterScreen(),
        AppRoutes.forgetPasswordScreen: (context) => const ForgetPasswordScree(),
        AppRoutes.eventDetailsScreen: (context) => const EventDetailsScreen(),
        AppRoutes.createEventScreen: (context) => const CreateEventScreen(),
        AppRoutes.bottomNavBarScreen: (context) => const BottomNavBarScreen(),
      },
    );
  }
}
