import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../config/app_config.dart';
import '../utils/responsive.dart';
import '../widgets/hero_section_new.dart';
import '../widgets/about_preview_section.dart';
import '../widgets/skills_preview_section.dart';
import '../widgets/featured_projects_section.dart';
import '../widgets/contact_preview_section.dart';

class HomeScreenNew extends StatelessWidget {
  const HomeScreenNew({super.key});

  @override
  Widget build(BuildContext context) {
    final config = AppConfig.defaultConfig;
    final homeConfig = config.pages.home;
    final padding = ResponsiveHelper.getPadding(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: AnimationLimiter(
              child: Column(
                children: AnimationConfiguration.toStaggeredList(
                  duration: const Duration(milliseconds: 375),
                  childAnimationBuilder: (widget) => FadeInAnimation(
                    child: SlideAnimation(
                      verticalOffset: 50.0,
                      child: widget,
                    ),
                  ),
                  children: [
                    HeroSectionNew(heroConfig: homeConfig.heroSection),
                    Container(
                      padding: EdgeInsets.all(padding),
                      child: Column(
                        children: [
                          AboutPreviewSection(
                            config: homeConfig.aboutPreview,
                          ),
                          const SizedBox(height: 60),
                          SkillsPreviewSection(
                            config: homeConfig.skillsPreview,
                          ),
                          const SizedBox(height: 60),
                          FeaturedProjectsSection(
                            config: homeConfig.featuredProjects,
                          ),
                          const SizedBox(height: 60),
                          ContactPreviewSection(
                            config: homeConfig.contactPreview,
                          ),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

