import 'package:flutter/material.dart';
import '../config/app_config.dart';
import '../utils/responsive.dart';
import '../utils/theme_helper.dart';

class SkillsPreviewSection extends StatelessWidget {
  final SkillsPreviewConfig config;

  const SkillsPreviewSection({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveHelper.isMobile(context);
    final isGrid = config.layout.desktop == 'grid_3' && !isMobile;
    final columns = isGrid ? 3 : 1;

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
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 3,
            ),
            itemCount: config.items.length,
            itemBuilder: (context, index) {
              return Chip(
                label: Text(config.items[index]),
                backgroundColor: ThemeHelper.primaryColor.withOpacity(0.1),
                side: BorderSide(
                  color: ThemeHelper.primaryColor.withOpacity(0.3),
                ),
                labelStyle: TextStyle(
                  color: ThemeHelper.textColor,
                  fontSize: 14,
                ),
              );
            },
          )
        else
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: config.items
                  .map((item) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Chip(
                          label: Text(item),
                          backgroundColor:
                              ThemeHelper.primaryColor.withOpacity(0.1),
                          side: BorderSide(
                            color: ThemeHelper.primaryColor.withOpacity(0.3),
                          ),
                          labelStyle: TextStyle(
                            color: ThemeHelper.textColor,
                            fontSize: 14,
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ),
        const SizedBox(height: 24),
        Center(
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
    );
  }
}

