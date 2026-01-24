import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/widgets/ratings_widget.dart';

class ProductInfoSection extends StatelessWidget {
  final double price;
  final double regularPrice;
  final String category;
  final String name;
  final double rating;
  final int reviewCount;
  final String description;

  const ProductInfoSection({
    super.key,
    required this.price,
    required this.regularPrice,
    required this.category,
    required this.name,
    required this.rating,
    required this.reviewCount,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 6.w,
            children: [
              Text(
                '\$$price',
                style: AppTextStyles.titleLarge.copyWith(
                    color: AppColors.deepRed, fontWeight: FontWeight.bold),
              ),
              Text(
                '\$$regularPrice',
                style: AppTextStyles.titleMedium.copyWith(
                    decoration: TextDecoration.lineThrough,
                    color: AppColors.textGrey),
              ),
            ],
          ),
          gap6,
          Text(
            category,
            style: AppTextStyles.titleMedium,
          ),
          gap6,
          Text(
            name,
            style: AppTextStyles.titleLarge,
          ),

          if(reviewCount > 0)
          Row(
            children: [
              RatingWidget(rating: rating),
              gap12,
              Text(
                '$reviewCount Reviews',
                style: AppTextStyles.bodyMedium,
              )
            ],
          ),
          Html(data: description)
        ],
      ),
    );
  }
}
