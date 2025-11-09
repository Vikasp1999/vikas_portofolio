import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../utils/app_colors.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Skills & Technologies',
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
          _buildSkillCategory('Mobile Development', [
            _SkillItem('Flutter', 0.95, FontAwesomeIcons.mobile),
            _SkillItem('Dart', 0.90, FontAwesomeIcons.code),
            _SkillItem('Java/Kotlin', 0.75, FontAwesomeIcons.android),
            _SkillItem('Swift/Obj-C', 0.70, FontAwesomeIcons.apple),
          ]),
          const SizedBox(height: 32),
          _buildSkillCategory('State Management', [
            _SkillItem('Provider', 0.95, FontAwesomeIcons.cogs),
            _SkillItem('GetX', 0.85, FontAwesomeIcons.exchange),
            _SkillItem('BLoC Pattern', 0.80, FontAwesomeIcons.cubes),
            _SkillItem('setState', 0.90, FontAwesomeIcons.sync),
          ]),
          const SizedBox(height: 32),
          _buildSkillCategory('Architecture & Database', [
            _SkillItem('MVVM', 0.90, FontAwesomeIcons.sitemap),
            _SkillItem('Clean Architecture', 0.85, FontAwesomeIcons.layerGroup),
            _SkillItem('Firebase', 0.90, FontAwesomeIcons.fire),
            _SkillItem('SQLite', 0.80, FontAwesomeIcons.database),
          ]),
          const SizedBox(height: 32),
          _buildSkillCategory('APIs & Integration', [
            _SkillItem('REST APIs', 0.90, FontAwesomeIcons.server),
            _SkillItem('Firebase Auth', 0.85, FontAwesomeIcons.userShield),
            _SkillItem('Payment Gateways', 0.80, FontAwesomeIcons.creditCard),
            _SkillItem('Google APIs', 0.85, FontAwesomeIcons.google),
          ]),
          const SizedBox(height: 32),
          _buildSkillCategory('Tools & Others', [
            _SkillItem('Git', 0.90, FontAwesomeIcons.git),
            _SkillItem('Android Studio', 0.95, FontAwesomeIcons.android),
            _SkillItem('Adobe XD/Figma', 0.80, FontAwesomeIcons.figma),
            _SkillItem('Postman', 0.85, FontAwesomeIcons.mailBulk),
          ]),
        ],
      ),
    );
  }

  Widget _buildSkillCategory(String title, List<_SkillItem> skills) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 20),
        ...skills.map((skill) => _buildSkillBar(skill)),
      ],
    );
  }

  Widget _buildSkillBar(_SkillItem skill) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FaIcon(
                skill.icon,
                color: AppColors.primary,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(
                skill.name,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Text(
                '${(skill.level * 100).toInt()}%',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(3),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: skill.level,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                  ),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillItem {
  final String name;
  final double level;
  final IconData icon;

  _SkillItem(this.name, this.level, this.icon);
}
