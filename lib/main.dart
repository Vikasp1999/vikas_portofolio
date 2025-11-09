import 'package:flutter/material.dart';
import 'utils/theme_helper.dart';
import 'screens/home_screen_new.dart';
import 'screens/about_screen.dart';
import 'screens/projects_screen.dart';
import 'screens/experience_screen.dart';
import 'screens/contact_screen.dart';
import 'screens/resume_screen.dart';
import 'widgets/responsive_navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vikas Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeHelper.getTheme(),
      initialRoute: '/',
      routes: {
        '/': (context) => const MainNavigation(),
        '/home': (context) => const MainNavigation(initialIndex: 0),
        '/about': (context) => const MainNavigation(initialIndex: 1),
        '/projects': (context) => const MainNavigation(initialIndex: 2),
        '/experience': (context) => const MainNavigation(initialIndex: 3),
        '/contact': (context) => const MainNavigation(initialIndex: 4),
        '/resume': (context) => const ResumeScreen(),
      },
    );
  }
}

class MainNavigation extends StatefulWidget {
  final int initialIndex;

  const MainNavigation({super.key, this.initialIndex = 0});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  void _onNavigate(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  Widget _getScreen(int index) {
    switch (index) {
      case 0:
        return const HomeScreenNew();
      case 1:
        return const AboutScreen();
      case 2:
        return const ProjectsScreen();
      case 3:
        return const ExperienceScreen();
      case 4:
        return const ContactScreen();
      default:
        return const HomeScreenNew();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveNavigation(
      currentIndex: _currentIndex,
      onNavigate: _onNavigate,
      child: _getScreen(_currentIndex),
    );
  }
}
