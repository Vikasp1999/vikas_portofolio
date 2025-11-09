import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/app_config.dart';
import '../utils/responsive.dart';
import '../utils/theme_helper.dart';
import '../widgets/section_header.dart';

class ResumeScreen extends StatelessWidget {
  const ResumeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final config = AppConfig.defaultConfig;
    final resumeConfig = config.pages.resume;
    final padding = ResponsiveHelper.getPadding(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SectionHeader(
                    title: resumeConfig.title,
                    animation: 'fade_in',
                  ),
                  const SizedBox(height: 60),
                  Container(
                    padding: const EdgeInsets.all(40),
                    decoration: ThemeHelper.getGlassmorphismDecoration(
                      borderRadius: 16,
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.description,
                          size: 64,
                          color: ThemeHelper.primaryColor,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Download My Resume',
                          style: ThemeHelper.getHeadingStyle(fontSize: 24),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Click the button below to download my resume',
                          style: ThemeHelper.getBodyStyle(),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),
                        ElevatedButton.icon(
                          onPressed: () => _downloadResume(resumeConfig.filePath),
                          icon: const Icon(Icons.download),
                          label: Text(resumeConfig.buttonText),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ThemeHelper.primaryColor,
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _downloadResume(String filePath) async {
    // In a real app, you would use a package like `dio` or `http` to download the file
    // For now, we'll just show a message
    // You can also use url_launcher to open the file if it's hosted online
    final uri = Uri.parse('https://example.com/$filePath'); // Replace with actual URL
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

