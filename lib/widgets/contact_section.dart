import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/app_colors.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Get In Touch',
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
            'I\'m always interested in new opportunities and exciting projects. Whether you have a project in mind or want to discuss Flutter development opportunities, feel free to reach out!',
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
                child: _buildContactCard(
                  'Email',
                  'vikas.workjs@gmail.com',
                  FontAwesomeIcons.envelope,
                  AppColors.primary,
                  () => _launchEmail(),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildContactCard(
                  'Phone',
                  '+91 7401540004',
                  FontAwesomeIcons.phone,
                  AppColors.secondary,
                  () => _launchPhone(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildContactCard(
                  'Location',
                  'Madhavaram, Chennai, TN',
                  FontAwesomeIcons.mapMarkerAlt,
                  Colors.green,
                  () => _launchLocation(),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildContactCard(
                  'GitHub',
                  'github.com/vikaspatel',
                  FontAwesomeIcons.github,
                  Colors.grey[300]!,
                  () => _launchGitHub(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildContactCard(
                  'LinkedIn',
                  'linkedin.com/in/vikas-p',
                  FontAwesomeIcons.linkedin,
                  Colors.blue[700]!,
                  () => _launchLinkedIn(),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildContactCard(
                  'Portfolio',
                  'vikas-portfolio.dev',
                  FontAwesomeIcons.globe,
                  Colors.purple,
                  () => _launchPortfolio(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          Center(
            child: ElevatedButton.icon(
              onPressed: () => _launchEmail(),
              icon: const FaIcon(FontAwesomeIcons.paperPlane, size: 16),
              label: const Text('Send Message'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(height: 60),
          const Divider(color: AppColors.surface),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              '© 2024 Vikas P. Built with Flutter ❤️',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: FaIcon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'vikas.workjs@gmail.com',
      query: 'subject=Flutter Development Inquiry',
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  void _launchPhone() async {
    final Uri phoneUri = Uri(scheme: 'tel', path: '+917401540004');
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    }
  }

  void _launchLocation() async {
    final Uri locationUri =
        Uri.parse('https://maps.google.com/?q=Madhavaram,Chennai,Tamil Nadu');
    if (await canLaunchUrl(locationUri)) {
      await launchUrl(locationUri);
    }
  }

  void _launchLinkedIn() async {
    final Uri linkedInUri = Uri.parse('https://linkedin.com/in/vikas-p');
    if (await canLaunchUrl(linkedInUri)) {
      await launchUrl(linkedInUri);
    }
  }

  void _launchGitHub() async {
    final Uri githubUri = Uri.parse('https://github.com/vikaspatel');
    if (await canLaunchUrl(githubUri)) {
      await launchUrl(githubUri);
    }
  }

  void _launchPortfolio() async {
    final Uri portfolioUri = Uri.parse('https://vikas-portfolio.dev');
    if (await canLaunchUrl(portfolioUri)) {
      await launchUrl(portfolioUri);
    }
  }
}
