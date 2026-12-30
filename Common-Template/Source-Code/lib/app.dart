import 'package:material_ui/material_ui.dart';

import 'screens/alerts_screen.dart';
import 'screens/checklist_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/emergency_contacts_screen.dart';
import 'screens/first_aid_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/kit_categories_screen.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/register_screen.dart';
import 'screens/splash_screen.dart';
import 'services/auth_service.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  final AuthService _authService = AuthService();
  int _selectedIndex = 0;
  bool _showSplash = true;
  bool _showOnboarding = true;
  bool _isAuthenticated = false;
  bool _showRegister = false;
  bool _showForgotPassword = false;

  bool _checkInitialAuth() {
    try {
      return _authService.currentUser != null;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      Builder(
        builder: (navContext) => DashboardScreen(
          onCalculate: () => setState(() => _selectedIndex = 1),
          onQuickAction: (action) {
            if (action == 'Emergency Kit') {
              setState(() => _selectedIndex = 1);
            } else if (action == 'Checklist') {
              Navigator.of(navContext).push(
                MaterialPageRoute<void>(builder: (_) => const ChecklistScreen()),
              );
            } else if (action == 'Alerts') {
              setState(() => _selectedIndex = 2);
            } else if (action == 'Contacts') {
              Navigator.of(navContext).push(
                MaterialPageRoute<void>(
                  builder: (_) => const EmergencyContactsScreen(),
                ),
              );
            }
          },
          onEmergencyShortcut: (shortcut) {
            if (shortcut == 'First Aid Quick Guide') {
              Navigator.of(navContext).push(
                MaterialPageRoute<void>(builder: (_) => const FirstAidScreen()),
              );
            } else {
              Navigator.of(navContext).push(
                MaterialPageRoute<void>(
                  builder: (_) => const EmergencyContactsScreen(),
                ),
              );
            }
          },
        ),
      ),
      const KitCategoriesScreen(),
      const AlertsScreen(),
      const GuideScreen(),
    ];

    return MaterialApp(
      title: 'ReadyBox',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _showSplash
          ? SplashScreen(
              isAuthenticatedResolver: _checkInitialAuth,
              onComplete: (authenticated) => setState(() {
                _isAuthenticated = authenticated;
                _showSplash = false;
              }),
            )
          : _isAuthenticated
              ? Scaffold(
                  body: IndexedStack(index: _selectedIndex, children: destinations),
                  bottomNavigationBar: NavigationBar(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                    destinations: const [
                      NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
                      NavigationDestination(icon: Icon(Icons.backpack_outlined), selectedIcon: Icon(Icons.backpack), label: 'Kits'),
                      NavigationDestination(icon: Icon(Icons.notifications_outlined), selectedIcon: Icon(Icons.notifications), label: 'Alerts'),
                      NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Guide'),
                    ],
                  ),
                )
              : _showOnboarding
                  ? OnboardingScreen(
                      onComplete: () =>
                          setState(() => _showOnboarding = false),
                    )
                  : _showForgotPassword
              ? ForgotPasswordScreen(
                  authService: _authService,
                  onBackToLogin: () =>
                      setState(() => _showForgotPassword = false),
                )
              : _showRegister
                  ? RegisterScreen(
                      authService: _authService,
                      onRegisterSuccess: () => setState(() {
                        _isAuthenticated = true;
                        _showRegister = false;
                      }),
                      onBackToLogin: () => setState(() => _showRegister = false),
                    )
                  : LoginScreen(
                      onLoginSuccess: () =>
                          setState(() => _isAuthenticated = true),
                      onSignUp: () => setState(() => _showRegister = true),
                      onForgotPassword: () =>
                          setState(() => _showForgotPassword = true),
                    ),
    );
  }
}
