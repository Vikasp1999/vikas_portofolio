import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../config/app_config.dart';
import '../utils/responsive.dart';
import '../utils/theme_helper.dart';

class HeroSectionNew extends StatelessWidget {
  final HeroSectionConfig heroConfig;

  const HeroSectionNew({super.key, required this.heroConfig});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isStacked = heroConfig.layout.mobile == 'stacked' && isMobile;
    final height = MediaQuery.of(context).size.height * 0.9;

    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            ThemeHelper.backgroundColor,
            ThemeHelper.primaryColor.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(ResponsiveHelper.getPadding(context)),
        child: isStacked
            ? _buildStackedLayout(context)
            : _buildSideBySideLayout(context),
      ),
    );
  }

  // ✅ Layout 1: Mobile stacked layout
  Widget _buildStackedLayout(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildProfileImage(context),
        const SizedBox(height: 40),
        _buildContent(context),
      ],
    );
  }

  // ✅ Layout 2: Web/Desktop side-by-side layout
  Widget _buildSideBySideLayout(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: _buildContent(context),
        ),
        const SizedBox(width: 5),
        Expanded(
          flex: 1,
          child: _buildProfileImage(context),
        ),
      ],
    );
  }

  // ✅ FIXED: The correct method name
  Widget _buildProfileImage(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final screenWidth = MediaQuery.of(context).size.width;

    // ✅ Mobile → smaller | Tablet → medium | Desktop → large
    double imageSize = isMobile
        ? screenWidth * 0.6 // 60% of screen width
        : screenWidth * 0.25; // 25% of screen width (desktop)

    // Limit max size — avoid becoming too huge on large monitors
    imageSize = imageSize.clamp(150, 350);

    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          heroConfig.profileImage,
          width: imageSize,
          height: imageSize,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // ✅ Content area (Text + animated title + buttons)
  Widget _buildContent(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello, I\'m',
          style: TextStyle(
            fontSize: 24,
            color: ThemeHelper.textColor.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          heroConfig.name,
          style: ThemeHelper.getHeadingStyle(fontSize: 48),
        ),
        const SizedBox(height: 16),

        // ✅ Animated typing text
        SizedBox(
          height: 60,
          child: AnimatedTextKit(
            animatedTexts: [
              TyperAnimatedText(
                heroConfig.title,
                textStyle: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: ThemeHelper.primaryColor,
                ),
                speed: const Duration(milliseconds: 100),
              ),
            ],
            repeatForever: true,
            pause: const Duration(milliseconds: 1000),
          ),
        ),

        const SizedBox(height: 24),

        Text(
          heroConfig.tagline,
          style: ThemeHelper.getBodyStyle(fontSize: 18),
        ),

        const SizedBox(height: 40),

        // ✅ Buttons
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: heroConfig.buttons
              .map((button) => _buildButton(context, button))
              .toList(),
        ),
      ],
    );
  }

  // ✅ Buttons UI
  Widget _buildButton(BuildContext context, ButtonConfig button) {
    final isPrimary = button.action == 'go_to_projects';

    return ElevatedButton.icon(
      onPressed: () => _handleButtonAction(context, button.action),
      icon: Icon(
        isPrimary ? Icons.visibility : Icons.download,
        color: isPrimary ? Colors.white : ThemeHelper.primaryColor,
        size: 16,
      ),
      label: Text(button.text),
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? ThemeHelper.primaryColor : Colors.white,
        foregroundColor: isPrimary ? Colors.white : ThemeHelper.primaryColor,
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(
            color: ThemeHelper.primaryColor,
            width: isPrimary ? 0 : 2,
          ),
        ),
      ),
    );
  }

  // ✅ Button click actions
  void _handleButtonAction(BuildContext context, String action) {
    switch (action) {
      case 'go_to_projects':
        Navigator.pushNamed(context, '/projects');
        break;

      case 'download_resume':
        Navigator.pushNamed(context, '/resume');
        break;

      default:
        break;
    }
  }
}
