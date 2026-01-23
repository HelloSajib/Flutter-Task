import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertask/core/mock_data/mock_data.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/features/product_details/presentation/widgets/sections/add_to_cart_section.dart';
import 'package:fluttertask/features/product_details/presentation/widgets/sections/product_image_section.dart';
import 'package:fluttertask/features/product_details/presentation/widgets/sections/product_info_section.dart';

class ProductDetailsPage extends HookWidget {
  static const String path = "/product-details";
  static const String name = "product-details";

  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SizedBox(
        width: 1.sw,
        height: 1.sh,
        child: SingleChildScrollView(
          child: Column(
            children: [
              ProductImageSection(),
              gap24,
              ProductInfoSection(
                price: 6.99,
                regularPrice: 9.0,
                category: "MOBILE PHONES",
                name: "Samsung Galaxy Z Fold3 5G 3 colors in 512GB",
                rating: 5,
                reviewCount: 6,
                description: MockData.dummyProductDescription,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AddToCartSection(),
    );
  }
}
