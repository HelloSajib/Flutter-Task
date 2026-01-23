import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/ui_helpers/decoration.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/features/product_details/presentation/widgets/app_bar/product_details_app_bar.dart';
import 'package:fluttertask/widgets/network_image_widget.dart';

class ProductImageSection extends StatelessWidget {
  const ProductImageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: .topCenter,
      clipBehavior: .none,
      children: [
        Container(
          color: AppColors.primaryColor.withValues(alpha: 0.10),
          child: SafeArea(
            child: Column(
              children: [
                const ProductDetailsAppBar(),
                NetworkImageWidget(
                  width: 1.sw,
                  height: 350.h,
                  imageUrl:
                      "https://static.vecteezy.com/system/resources/thumbnails/056/102/431/small/futuristic-headphones-with-blue-neon-lights-isolated-on-transparent-background-free-png.png",
                ),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: -35,
          child: Row(
            spacing: 10.w,
            children: List.generate(4, (index) {
              return Container(
                width: 70.w,
                height: 70.w,
                padding: padding12,
                decoration: primaryDecoration,
                child: NetworkImageWidget(
                  imageUrl:
                      "https://static.vecteezy.com/system/resources/thumbnails/056/102/431/small/futuristic-headphones-with-blue-neon-lights-isolated-on-transparent-background-free-png.png",
                ),
              );
            }),
          ),
        )
      ],
    );
  }
}
