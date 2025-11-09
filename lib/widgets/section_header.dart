import 'package:flutter/material.dart';
import '../utils/theme_helper.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String animation;

  const SectionHeader({
    super.key,
    required this.title,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: ThemeHelper.getHeadingStyle(),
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
      ],
    );
  }
}

