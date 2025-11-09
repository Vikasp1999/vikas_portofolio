import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../config/app_config.dart';
import '../utils/responsive.dart';
import '../utils/theme_helper.dart';
import '../widgets/section_header.dart';

class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final config = AppConfig.defaultConfig;
    final experienceConfig = config.pages.experience;
    final isMobile = ResponsiveHelper.isMobile(context);
    // Use vertical layout on mobile, or if desktop config specifies vertical
    final isVertical = isMobile || experienceConfig.layout.desktop == 'timeline_vertical';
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
                      horizontalOffset: isMobile ? 0 : 50.0,
                      child: FadeInAnimation(child: widget),
                    ),
                    children: [
                      SectionHeader(
                        title: experienceConfig.title,
                        animation: 'fade_in_up',
                      ),
                      const SizedBox(height: 40),
                      if (isVertical)
                        ...experienceConfig.jobs
                            .asMap()
                            .entries
                            .map((entry) => Padding(
                                  padding: const EdgeInsets.only(bottom: 24),
                                  child: _buildJobCard(entry.value, entry.key),
                                ))
                      else
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: experienceConfig.jobs
                              .asMap()
                              .entries
                              .map((entry) {
                                final isLast = entry.key == experienceConfig.jobs.length - 1;
                                return Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      right: isLast ? 0 : 16,
                                    ),
                                    child: _buildJobCard(entry.value, entry.key),
                                  ),
                                );
                              })
                              .toList(),
                        ),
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

  Widget _buildJobCard(JobConfig job, int index) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: ThemeHelper.getGlassmorphismDecoration(
        borderRadius: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: ThemeHelper.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.work,
                  color: ThemeHelper.primaryColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.role,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: ThemeHelper.textColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      job.company,
                      style: TextStyle(
                        fontSize: 16,
                        color: ThemeHelper.primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: ThemeHelper.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  job.period,
                  style: TextStyle(
                    fontSize: 12,
                    color: ThemeHelper.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...job.work.map((workItem) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: ThemeHelper.primaryColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        workItem,
                        style: ThemeHelper.getBodyStyle(fontSize: 14),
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

