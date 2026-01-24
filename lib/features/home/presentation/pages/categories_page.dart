import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:fluttertask/core/constants/api_urls.dart';
import 'package:fluttertask/core/utils/extensions/null_empty_extension.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/features/home/data/models/home_data_model.dart';
import 'package:fluttertask/features/home/presentation/bloc/home_bloc.dart';
import 'package:fluttertask/features/home/presentation/widgets/item_view/category_item_view.dart';
import 'package:fluttertask/features/products/presentation/pages/category_products_page.dart';
import 'package:fluttertask/widgets/app_bars/primary_app_bar.dart';
import 'package:fluttertask/widgets/empty_widget.dart';
import 'package:go_router/go_router.dart';

class CategoriesPage extends HookWidget {

  static String get path => "/categories";
  static String get name => "categories";

  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PrimaryAppBar(title: "Categories"),
      body: SafeArea(
        child: Container(
          width: 1.sw,
          height: 1.sh,
          padding: padding24,
          child: BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {

              if(state.homepageCategories.isNotNullAndNotEmpty){
                return MasonryGridView.count(
                  crossAxisCount: 4,
                  crossAxisSpacing: 5.w,
                  mainAxisSpacing: 15.h,
                  itemCount: state.homepageCategories?.length,
                  itemBuilder: (context, index) {

                    HomepageCategory category = state.homepageCategories![index];

                    return InkWell(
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
                        name: category.name ?? "N/A",
                        image: ApiUrls.baseURL + (category.image ?? ""),
                      ),
                    );
                  }

                );

              }else{
                return EmptyWidget(
                    title: "No Categories Found",
                    description: "Please try again later"
                );
              }

            },
          ),
        ),
      ),
    );
  }
}
