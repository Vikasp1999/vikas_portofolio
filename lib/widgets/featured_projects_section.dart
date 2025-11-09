import 'package:flutter/material.dart';
import '../config/app_config.dart';
import '../utils/responsive.dart';
import '../utils/theme_helper.dart';
import '../widgets/section_header.dart';
import '../widgets/project_card.dart';

class FeaturedProjectsSection extends StatelessWidget {
  final FeaturedProjectsConfig config;

  const FeaturedProjectsSection({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isVertical = config.layout.mobile == 'vertical_list' && isMobile;
    final crossAxisCount = isVertical ? 1 : 3;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: config.title,
          animation: config.animation,
        ),
        const SizedBox(height: 40),
        if (isVertical)
          Column(
            children: config.projects
                .map((project) => Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: ProjectCard(
                        project: project,
                        hoverEffect: 'scale_shadow',
                      ),
                    ))
                .toList(),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: 0.75,
            ),
            itemCount: config.projects.length,
            itemBuilder: (context, index) {
              return ProjectCard(
                project: config.projects[index],
                hoverEffect: 'scale_shadow',
              );
            },
          ),
        const SizedBox(height: 32),
        Center(
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/projects');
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
    );
  }
}

