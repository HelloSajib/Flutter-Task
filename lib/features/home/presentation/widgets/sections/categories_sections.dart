import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:fluttertask/core/utils/ui_helpers/decoration.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/features/home/presentation/widgets/section_header.dart';

class CategoriesSections extends StatelessWidget {
  const CategoriesSections({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: paddingH24,
      decoration: primaryDecoration,
      child: Column(
        children: [

          SectionHeader(
            title: "Categories",
            onActionTap: () {
              // TODO: Implement navigation
            },
          ),

          Row(
            mainAxisAlignment: .spaceAround,
            children: List.generate(4, (index) {
              return Column(
                children: [
                  CircleAvatar(
                    radius: 35.r,
                    backgroundColor: AppColors.primaryColor.withValues(alpha: 0.1),
                  ),

                  gap4,

                  Text(
                      "Gaming",
                      style: AppTextStyles.titleSmall
                  ),
                ],
              );
            }),
          ),

          gap16

        ],
      ),
    );
  }
}
