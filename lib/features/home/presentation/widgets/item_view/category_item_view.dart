import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';

class CategoryItemView extends StatelessWidget {
  final String image;
  final String name;

  const CategoryItemView({
    super.key,
    required this.image,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 35.r,
          backgroundColor: AppColors.primaryColor.withValues(alpha: 0.1),
        ),

        gap4,

        Text(
            name,
            style: AppTextStyles.titleSmall
        ),
      ],
    );
  }
}
