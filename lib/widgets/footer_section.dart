import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppTheme.secondaryColor,
      ),
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        children: [
          // Redes sociales
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialIcon(Icons.facebook, Colors.blue),
              const SizedBox(width: 16),
              _buildSocialIcon(Icons.discord, Colors.indigo),
              const SizedBox(width: 16),
              _buildSocialIcon(Icons.code, Colors.orange),
              const SizedBox(width: 16),
              _buildSocialIcon(Icons.camera_alt, Colors.pink),
            ],
          ),
          const SizedBox(height: 24),
          // Links
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 16,
            children: [
              _buildFooterLink('Inicio'),
              _buildFooterLink('Proyectos'),
              _buildFooterLink('Contacto'),
              _buildFooterLink('Blog'),
            ],
          ),
          const SizedBox(height: 24),
          // Copyright
          const Divider(color: Colors.white24, thickness: 1),
          const SizedBox(height: 16),
          const Text(
            '© 2024 Tu Nombre. Todos los derechos reservados.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          const Text(
            'Hecho con ❤️ en Flutter',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: 24,
      ),
    );
  }

  Widget _buildFooterLink(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white70,
        fontSize: 14,
      ),
    );
  }
}
