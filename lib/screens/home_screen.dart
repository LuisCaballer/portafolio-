import 'package:flutter/material.dart';
import '../widgets/header_section.dart';
import '../widgets/about_section.dart';
import '../widgets/hobbies_section.dart';
import '../widgets/comments_section.dart';
import '../widgets/footer_section.dart';
import '../routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Portafolio'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Información del Desarrollador',
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.developerInfo);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeaderSection(),
            SizedBox(height: 20),
            AboutSection(),
            SizedBox(height: 20),
            HobbiesSection(),
            SizedBox(height: 20),
            CommentsSection(),
            SizedBox(height: 20),
            FooterSection(),
          ],
        ),
      ),
    );
  }
}
