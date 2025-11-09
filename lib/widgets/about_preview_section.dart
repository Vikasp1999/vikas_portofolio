import 'package:flutter/material.dart';
import '../config/app_config.dart';
import '../utils/responsive.dart';
import '../utils/theme_helper.dart';

class AboutPreviewSection extends StatelessWidget {
  final AboutPreviewConfig config;

  const AboutPreviewSection({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: ThemeHelper.getGlassmorphismDecoration(
        borderRadius: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About Me',
            style: ThemeHelper.getHeadingStyle(fontSize: 28),
          ),
          const SizedBox(height: 16),
          Text(
            config.text,
            style: ThemeHelper.getBodyStyle(),
          ),
          const SizedBox(height: 24),
          Align(
            alignment: isMobile ? Alignment.centerLeft : Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/about');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ThemeHelper.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(config.button.text),
            ),
          ),
        ],
      ),
    );
  }
}
