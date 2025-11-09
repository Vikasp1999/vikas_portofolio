import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../utils/app_colors.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'About Me',
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: 60,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 40),
          const Text(
            'I\'m a results-driven Flutter developer with 3+ years of professional experience delivering high-quality, user-centric cross-platform mobile applications. I specialize in Flutter framework with expertise in Dart programming and modern mobile technologies.',
            style: TextStyle(
              fontSize: 18,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'My expertise includes state management with Provider, BLoC, and GetX, architectural patterns like MVVM and Clean Architecture, RESTful API integration, Firebase services, and successful app store deployment. I have hands-on experience with native integration and performance optimization.',
            style: TextStyle(
              fontSize: 18,
              color: AppColors.textSecondary,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                    '8+', 'Apps Deployed', FontAwesomeIcons.mobileAlt),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _buildStatCard(
                    '3+', 'Years Experience', FontAwesomeIcons.calendar),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                    '100+', 'Cities Served', FontAwesomeIcons.mapMarkerAlt),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: _buildStatCard(
                    '5⭐', 'App Store Rating', FontAwesomeIcons.star),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String number, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          FaIcon(
            icon,
            color: AppColors.primary,
            size: 32,
          ),
          const SizedBox(height: 16),
          Text(
            number,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
