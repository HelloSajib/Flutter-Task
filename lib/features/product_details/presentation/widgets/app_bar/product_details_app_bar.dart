import 'package:flutter/material.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:go_router/go_router.dart';

class ProductDetailsAppBar extends StatelessWidget {
  const ProductDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
      
          IconButton(
            onPressed: () => context.pop(),
            icon: CircleAvatar(
              backgroundColor: AppColors.primaryColor,
              child: Padding(
                padding: paddingLeft8,
                child: Icon(Icons.arrow_back_ios),
              ),
            ),
          ),
      
          Text(
            "Popular Sells",
            style: AppTextStyles.appBarTextStyles,
          ),
      
          IconButton(
              onPressed: (){},
              icon: Icon(
                Icons.favorite_outlined,
                color: AppColors.deepRed,
              )
          )
      
        ],
      ),
    );
  }
}
