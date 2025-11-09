import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../config/app_config.dart';
import '../utils/responsive.dart';
import '../utils/theme_helper.dart';
import '../widgets/section_header.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final config = AppConfig.defaultConfig;
    final aboutConfig = config.pages.about;
    final isMobile = ResponsiveHelper.isMobile(context);
    final padding = ResponsiveHelper.getPadding(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.all(padding),
              child: AnimationLimiter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: AnimationConfiguration.toStaggeredList(
                    duration: const Duration(milliseconds: 375),
                    childAnimationBuilder: (widget) => SlideAnimation(
                      verticalOffset: 50.0,
                      child: FadeInAnimation(child: widget),
                    ),
                    children: [
                      SectionHeader(
                        title: aboutConfig.title,
                        animation: aboutConfig.animation,
                      ),
                      const SizedBox(height: 40),
                      _buildProfileSection(
                          context, aboutConfig.profile, isMobile),
                      const SizedBox(height: 60),
                      _buildSkillsSection(
                          context, aboutConfig.skills, isMobile),
                      const SizedBox(height: 60),
                      _buildEducationSection(
                          context, aboutConfig.education, isMobile),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection(
      BuildContext context, ProfileConfig profile, bool isMobile) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: ThemeHelper.getGlassmorphismDecoration(
        color: Colors.white,
        borderRadius: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            profile.name,
            style: ThemeHelper.getHeadingStyle(fontSize: 32),
          ),
          const SizedBox(height: 8),
          Text(
            profile.role,
            style: TextStyle(
              fontSize: 20,
              color: ThemeHelper.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.location_on,
                  size: 16, color: ThemeHelper.textColor.withOpacity(0.7)),
              const SizedBox(width: 8),
              Text(
                profile.location,
                style: ThemeHelper.getBodyStyle(fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            profile.description,
            style: ThemeHelper.getBodyStyle(),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillsSection(
      BuildContext context, SkillsConfig skills, bool isMobile) {
    final categories = skills.categories;
    final isGrid = skills.layout.desktop == 'grid_3' && !isMobile;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Skills & Technologies',
          style: ThemeHelper.getHeadingStyle(fontSize: 28),
        ),
        const SizedBox(height: 8),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            color: ThemeHelper.primaryColor,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 32),
        if (isGrid)
          Wrap(
            spacing: 16, // Horizontal spacing
            runSpacing: 16, // Vertical spacing
            children: categories.entries.map((entry) {
              return SizedBox(
                width: (MediaQuery.of(context).size.width - 32) / 3 -
                    16, // Calculate width for 3 columns
                child: _buildSkillCategory(entry.key, entry.value),
              );
            }).toList(),
          )
        else
          ...categories.entries.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: _buildSkillCategory(entry.key, entry.value),
              )),
      ],
    );
  }

  Widget _buildSkillCategory(String category, List<String> skills) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: ThemeHelper.getGlassmorphismDecoration(
        borderRadius: 12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            category,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: ThemeHelper.textColor,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: skills
                .map((skill) => Chip(
                      label: Text(skill),
                      backgroundColor:
                          ThemeHelper.primaryColor.withOpacity(0.1),
                      labelStyle: TextStyle(
                        color: ThemeHelper.textColor,
                        fontSize: 12,
                      ),
                      side: BorderSide(
                        color: ThemeHelper.primaryColor.withOpacity(0.3),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationSection(
      BuildContext context, EducationConfig education, bool isMobile) {
    final isHorizontal =
        education.layout.desktop == 'timeline_horizontal' && !isMobile;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Education',
          style: ThemeHelper.getHeadingStyle(fontSize: 28),
        ),
        const SizedBox(height: 8),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            color: ThemeHelper.primaryColor,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 32),
        if (isHorizontal)
          Row(
            children: education.items
                .map((item) => Expanded(
                      child: _buildEducationItem(item),
                    ))
                .toList(),
          )
        else
          ...education.items.map((item) => _buildEducationItem(item)),
      ],
    );
  }

  Widget _buildEducationItem(EducationItemConfig item) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: EdgeInsets.all(20),
      decoration: ThemeHelper.getGlassmorphismDecoration(
        borderRadius: 12,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // Add this to make height auto-adjust
        children: [
          Text(
            item.degree,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: ThemeHelper.textColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.institution,
            style: TextStyle(
              fontSize: 16,
              color: ThemeHelper.primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.year,
            style: ThemeHelper.getBodyStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
