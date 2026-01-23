import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:fluttertask/core/utils/ui_helpers/decoration.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/features/home/presentation/pages/categories_page.dart';
import 'package:fluttertask/features/home/presentation/pages/home_page.dart';
import 'package:fluttertask/features/home/presentation/widgets/item_view/category_item_view.dart';
import 'package:fluttertask/features/home/presentation/widgets/section_header.dart';
import 'package:go_router/go_router.dart';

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
            onActionTap: ()=> context.push(HomePage.path + CategoriesPage.path),
          ),

          Row(
            mainAxisAlignment: .spaceAround,
            children: List.generate(4, (index) {
              return CategoryItemView(
                  image: "",
                  name: "Gaming"
              );
            }),
          ),

          gap16

        ],
      ),
    );
  }
}
