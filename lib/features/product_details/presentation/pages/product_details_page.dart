import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertask/core/mock_data/mock_data.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:fluttertask/core/utils/ui_helpers/decoration.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/features/product_details/presentation/widgets/app_bar/product_details_app_bar.dart';
import 'package:fluttertask/widgets/buttons/primary_button.dart';
import 'package:fluttertask/widgets/network_image_widget.dart';
import 'package:fluttertask/widgets/ratings_widget.dart';

class ProductDetailsPage extends StatelessWidget {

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

              Stack(
                alignment: .topCenter,
                clipBehavior: .none,
                children: [


                  Container(
                    color: AppColors.primaryColor.withValues(alpha: 0.10),
                    child: SafeArea(
                      child: Column(
                        children: [

                          ProductDetailsAppBar(),

                          NetworkImageWidget(
                            width: 1.sw,
                            height: 350.h,
                            imageUrl: "https://static.vecteezy.com/system/resources/thumbnails/056/102/431/small/futuristic-headphones-with-blue-neon-lights-isolated-on-transparent-background-free-png.png",
                          ),

                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: -35,
                      child: Row(
                        spacing: 10.w,
                        children: List.generate(4, (index){
                          return Container(
                            width: 70.w,
                            height: 70.w,
                            padding: padding12,
                            decoration: primaryDecoration,
                            child: NetworkImageWidget(
                              imageUrl: "https://static.vecteezy.com/system/resources/thumbnails/056/102/431/small/futuristic-headphones-with-blue-neon-lights-isolated-on-transparent-background-free-png.png",
                            ),
                          );
                        }),
                      )
                  )

                ],
              ),

              gap24,

              Padding(
                padding: padding24,
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Row(
                      spacing: 6.w,
                      children: [
                        Text(
                          "\$6.99",
                          style: AppTextStyles.titleLarge.copyWith(
                            color: AppColors.deepRed,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        Text(
                          "\$9.0",
                          style: AppTextStyles.titleMedium.copyWith(
                              decoration: TextDecoration.lineThrough,
                              color: AppColors.textGrey
                          ),
                        ),

                      ],
                    ),

                    gap12,

                    Text(
                      "MOBILE PHONES",
                      style: AppTextStyles.titleMedium,
                    ),

                    gap12,

                    Text(
                      "Samsung Galaxy Z Fold3 5G 3 colors in 512GB",
                      style: AppTextStyles.titleLarge,
                    ),

                    Row(
                      children: [
                        RatingWidget(rating: 5),
                        gap12,
                        Text(
                          "6 Reviews",
                          style: AppTextStyles.bodyMedium,
                        )
                      ],
                    ),

                    Html(
                      data: MockData.dummyProductDescription
                    )

                  ],
                ),
              ),

            ],
          ),
        ),
      ),

      bottomNavigationBar: Container(
        width: 1.sw,
        height: 80.h,
        padding: paddingH24,
        decoration: BoxDecoration(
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
                label: Text("5"),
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
                onPressed: (){},
                textColor: AppColors.textPrimary,
              ),
            )
          ],
        ),
      ),

    );
  }
}
