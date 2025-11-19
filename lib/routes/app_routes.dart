import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/developer_info_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String developerInfo = '/developer-info';

  static Map<String, WidgetBuilder> get routes {
    return {
      home: (context) => const HomeScreen(),
      developerInfo: (context) => const DeveloperInfoScreen(),
    };
  }
}
