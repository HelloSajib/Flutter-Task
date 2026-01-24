import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/widgets/buttons/primary_button.dart';

class AddToCartSection extends StatelessWidget {
  const AddToCartSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      height: 80.h,
      padding: paddingH24,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x3A000000),
            blurRadius: 80,
            offset: Offset(-9, -1),
            spreadRadius: 0,
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50.w,
            height: 50.w,
            padding: padding12,
            color: AppColors.background,
            child: Badge(
              label: const Text("5"),
              backgroundColor: AppColors.primaryColor,
              child: SvgPicture.asset(
                "assets/icons/cart_icon.svg",
              ),
            ),
          ),
          gap12,
          Expanded(
            child: PrimaryButton(
              text: "Add to Cart",
              onPressed: () {},
              textColor: AppColors.textPrimary,
            ),
          )
        ],
      ),
    );
  }
}
