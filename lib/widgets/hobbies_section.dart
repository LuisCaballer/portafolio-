import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

class HobbiesSection extends StatelessWidget {
  const HobbiesSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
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
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: Colors.orange,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Hobbies',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildHobbyItem(
                icon: Icons.sports_soccer,
                hobby: 'Deportes',
                description: 'Fútbol',
                color: Colors.green,
              ),
              _buildHobbyItem(
                icon: Icons.music_note,
                hobby: 'Música',
                description: 'Tocar el piano y la flauta',
                color: Colors.purple,
              ),
              _buildHobbyItem(
                icon: Icons.book,
                hobby: 'Lectura',
                description: 'Ciencia ficcion',
                color: Colors.blue,
              ),
              _buildHobbyItem(
                icon: Icons.videogame_asset,
                hobby: 'Videojuegos',
                description: 'Clash Royale',
                color: Colors.red,
              ),
              _buildHobbyItem(
                icon: Icons.travel_explore,
                hobby: 'Viajar',
                description: 'Conocer nuevos lugares',
                color: Colors.teal,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHobbyItem({
    required IconData icon,
    required String hobby,
    required String description,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hobby,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.secondaryColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
