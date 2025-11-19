import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _buildSectionCard(
            context,
            title: 'Sobre mí',
            icon: Icons.person_outline,
            content:
                'Soy un chico simple con gustos simples, ver peliculas y leer. '
                'Anteriormente trabajaba como bartender y mi experiencia se  '
                'expandio desde el Caney de Felo hasta el Dynasty, '
                'me la paso la mayor parte del tiempo durmiendo',
            color: AppTheme.primaryColor,
          ),
          const SizedBox(height: 16),
          _buildSectionCard(
            context,
            title: '¿Qué hago?',
            icon: Icons.code,
            content:
                'Me gusta ver peliculas, leer un buen libro y pasear con amigos. '
                'Me gusta ayudar a mi familia como preparar la comida y limpiar,  '
                'cuando no estoy haciendo nada aprovecho para practicar un poco , '
                'programacion.',
            color: AppTheme.accentColor,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required String content,
    required Color color,
  }) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 28),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
