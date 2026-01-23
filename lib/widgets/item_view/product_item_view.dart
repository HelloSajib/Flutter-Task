import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:fluttertask/core/utils/ui_helpers/alignments.dart';
import 'package:fluttertask/core/utils/ui_helpers/decoration.dart';
import 'package:fluttertask/core/utils/ui_helpers/margins.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/radius.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/widgets/network_image_widget.dart';
import 'package:fluttertask/widgets/ratings_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProductItemView extends HookWidget {
  final String productId;
  final double? width;
  final double? height;
  final double price;
  final double? regularPrice;
  final int? discount;
  final bool? freeDelivery;
  final String imageUrl;
  final int stock;
  final String productTitle;
  final double? productRating;
  final int? totalReview;
  final EdgeInsetsGeometry? margin;

  const ProductItemView({
    super.key,
    this.width,
    this.height,
    this.margin,
    this.freeDelivery,
    this.productRating,
    this.totalReview,
    this.regularPrice,
    this.discount,
    required this.productId,
    required this.stock,
    required this.price,
    required this.imageUrl,
    required this.productTitle,
  });


  @override
  Widget build(BuildContext context) {


    return Stack(
      children: [
        Container(
          width: width ?? 160.w,
          height: height,
          decoration: primaryDecoration,
          margin: margin ?? marginRight12,
          padding: padding12,
          child: Column(
            crossAxisAlignment: crossStart,
            children: [

              Padding(
                padding: .all(12.w),
                child: NetworkImageWidget(
                  imageUrl: imageUrl,
                  width: 1.sw,
                  height: 110.h,
                ),
              ),

              gap6,

              RatingWidget(
                  rating: productRating ?? 0.0,
              ),

              Text(
                productTitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.primary,
              ),


              Row(
                spacing: 6.w,
                children: [
                  Text(
                    "৳ ${price.toStringAsFixed(2)}",
                    style: AppTextStyles.primary.copyWith(
                      color: AppColors.deepRed,
                    ),
                  ),
                  Text(
                    "৳ ${regularPrice!.toStringAsFixed(2)}",
                    style: AppTextStyles.labelSmall.copyWith(
                      decoration: TextDecoration.lineThrough,
                      color: AppColors.textGrey
                    ),
                  ),

                ],
              ),


            ],
          ),
        ),

        Positioned(
          top: 15,
          right: 15,
          child: Icon(
            Icons.favorite,
            size: 20.sp,
            color: AppColors.grey,
          ),
        )
      ],
    );
  }
}
