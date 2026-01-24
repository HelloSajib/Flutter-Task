import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertask/core/constants/api_urls.dart';
import 'package:fluttertask/core/utils/extensions/null_empty_extension.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:fluttertask/core/utils/ui_helpers/decoration.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/features/home/presentation/bloc/home_bloc.dart';
import 'package:fluttertask/features/home/presentation/pages/categories_page.dart';
import 'package:fluttertask/features/home/presentation/pages/home_page.dart';
import 'package:fluttertask/features/home/presentation/widgets/item_view/category_item_view.dart';
import 'package:fluttertask/features/home/presentation/widgets/section_header.dart';
import 'package:fluttertask/features/products/presentation/pages/category_products_page.dart';
import 'package:fluttertask/widgets/empty_widget.dart';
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
        crossAxisAlignment: .center,
        children: [

          SectionHeader(
            title: "Categories",
            onActionTap: () => context.push(HomePage.path + CategoriesPage.path),
          ),

          BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {

              if(state.homepageCategories.isNotNullAndNotEmpty){
                return SingleChildScrollView(
                  scrollDirection: .horizontal,
                  child: Row(
                    mainAxisAlignment: .spaceAround,
                    spacing: 10.w,
                    children: (state.homepageCategories ?? []).map((category) {
                      return GestureDetector(
                        onTap: () {
                          Map<String, dynamic> queryParameters = {
                            "categoryId": category.id.toString(),
                            "categoryName": category.name
                          };
                          context.pushNamed(
                            CategoryProductsPage.name,
                            queryParameters: queryParameters
                          );
                        },
                        child: CategoryItemView(
                            image: ApiUrls.imageBaseURL + (category.image ?? ""),
                            name: category.name ?? "N/A"
                        ),
                      );
                    }).toList(),
                  ),
                );

              }else{
                return EmptyWidget(
                    title: "No Categories Found",
                    description: "Please try again later"
                );
              }

            },
          ),

          gap16

        ],
      ),
    );
  }
}
