import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:go_router/go_router.dart';

class PrimaryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PrimaryAppBar({super.key, required this.title});

  final String title;

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      leading: IconButton(
        onPressed: () => context.pop(),
        icon: CircleAvatar(
          backgroundColor: AppColors.primaryColor,
          child: Padding(
            padding: paddingLeft8,
            child: Icon(Icons.arrow_back_ios),
          ),
        ),
      ),
      title: Text(title, style: AppTextStyles.appBarTextStyles),
      centerTitle: true,
      elevation: 0,
    );
  }
}
