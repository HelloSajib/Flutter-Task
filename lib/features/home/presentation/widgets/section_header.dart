import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:flutter/material.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onActionTap;

  const SectionHeader({super.key, required this.title, this.onActionTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.subtitle, // your custom style
        ),
        TextButton(
          onPressed: onActionTap,
          child: Text(
            "See All",
            style: AppTextStyles.secondaryButtonStyle.copyWith(
              color: AppColors.grey,
            ),
          ),
        ),
      ],
    );
  }
}
