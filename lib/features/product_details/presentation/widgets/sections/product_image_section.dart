import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertask/core/constants/api_urls.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/ui_helpers/decoration.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/features/product_details/presentation/widgets/app_bar/product_details_app_bar.dart';
import 'package:fluttertask/widgets/network_image_widget.dart';

class ProductImageSection extends HookWidget {
  final String thumbImage;
  final List<String> variantsImages;

  const ProductImageSection({
    super.key,
    required this.thumbImage,
    required this.variantsImages
  });

  @override
  Widget build(BuildContext context) {

    final selectedImageUrl = useState<String>(thumbImage);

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
                  imageUrl: ApiUrls.imageBaseURL + selectedImageUrl.value,
                ),
              ],
            ),
          ),
        ),
        if (variantsImages.length > 1)
          Positioned(
            bottom: -35,
            child: Row(
              spacing: 10.w,
              children: variantsImages.map((imageUrl){

                final isSelected = imageUrl == selectedImageUrl.value;

                return InkWell(
                  onTap: () => selectedImageUrl.value = imageUrl,
                  child: Container(
                    width: 70.w,
                    height: 70.w,
                    padding: padding12,
                    decoration: isSelected ? primaryDecoration.copyWith(
                      border: Border.all(
                          color: AppColors.primaryColor,
                          width: 2.w
                      ),
                    ): primaryDecoration,
                    child: NetworkImageWidget(
                      imageUrl: ApiUrls.imageBaseURL + imageUrl,
                    ),
                  ),
                );

              }).toList(),
            ),
          )
      ],
    );
  }
}
