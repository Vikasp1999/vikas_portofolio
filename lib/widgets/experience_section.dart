import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../utils/app_colors.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Experience',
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
          _buildExperienceItem(
            'Flutter Developer, MTS - Software Development Stream-IV',
            'Gnxtace Technologies Pvt. Ltd.',
            'July 2024 - Present',
            [
              'Developed Meal Mate App - cross-platform food delivery application using Flutter with GetX state management',
              'Built Sponz App - professional networking and mentorship platform with AI-powered recommendations',
              'Created Boxicons App - AI-powered character interaction platform with secure payment integration',
              'Implemented responsive UI designs with seamless payment gateway integration',
              'Successfully deployed applications to both Google Play Store and Apple App Store',
            ],
            FontAwesomeIcons.briefcase,
          ),
          const SizedBox(height: 32),
          _buildExperienceItem(
            'Flutter Developer',
            'Aurven Technologies India Pvt. Ltd.',
            'August 2023 - August 2024',
            [
              'Developed Uncar App - India\'s first cloud-based fleet management platform',
              'Built HireMeCar App - comprehensive taxi rental platform serving 100+ cities',
              'Implemented real-time tracking, digital communication, and peer-to-peer fleet sharing',
              'Integrated APIs with OTAs, airlines, and corporate clients for business opportunities',
              'Designed scalable UI/UX architecture to handle high booking volumes',
            ],
            FontAwesomeIcons.rocket,
          ),
          const SizedBox(height: 32),
          _buildExperienceItem(
            'Junior Software Engineer',
            'Sun Riddhi Pvt. Ltd.',
            'December 2021 - April 2023',
            [
              'Developed 24HealthCare App - comprehensive hospital management system',
              'Built SunQuiz App - interactive quiz platform with real-time battle features',
              'Implemented appointment booking system with callback request functionality',
              'Created admin panel with role-based access control for healthcare management',
              'Developed competitive quiz features fostering user engagement and social interaction',
            ],
            FontAwesomeIcons.graduationCap,
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceItem(
    String position,
    String company,
    String duration,
    List<String> achievements,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: FaIcon(
                  icon,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      position,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      company,
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.accent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  duration,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.accent,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...achievements.map((achievement) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        achievement,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
