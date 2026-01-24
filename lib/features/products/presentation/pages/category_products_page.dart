import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:fluttertask/core/constants/api_urls.dart';
import 'package:fluttertask/core/mock_data/mock_data.dart' hide Product;
import 'package:fluttertask/core/utils/extensions/null_empty_extension.dart';
import 'package:fluttertask/core/utils/extensions/status_extension.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/ui_helpers/margins.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/features/product_details/presentation/pages/product_details_page.dart';
import 'package:fluttertask/features/products/data/models/products_model.dart';
import 'package:fluttertask/features/products/presentation/bloc/products_bloc.dart';
import 'package:fluttertask/features/products/presentation/bloc/products_event.dart';
import 'package:fluttertask/widgets/app_bars/primary_app_bar.dart';
import 'package:fluttertask/widgets/circle_loading.dart';
import 'package:fluttertask/widgets/empty_widget.dart';
import 'package:fluttertask/widgets/error_widget.dart';
import 'package:fluttertask/widgets/item_view/product_item_view.dart';
import 'package:fluttertask/widgets/text_forms/search_text_form_fields.dart';
import 'package:go_router/go_router.dart';

class CategoryProductsPage extends HookWidget {

  static const String path = "/category-products";
  static const String name = "category-products";

  final String categoryId;
  final String categoryName;

  const CategoryProductsPage({
    super.key,
    required this.categoryId,
    required this.categoryName
  });

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();

    void onSearch() {}

    void getCtgProducts() {
      context.read<ProductsBloc>().add(
          GetCategoryProducts(
              categoryId: categoryId
          )
      );
    }


    useEffect(() {
      Future.microtask(() => getCtgProducts());
      return null;
    }, []);


    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PrimaryAppBar(title: categoryName),
      body: Container(
        width: 1.sw,
        height: 1.sh,
        padding: paddingH24,
        child: Column(
          children: [

            gap12,

            SearchTextFormFields(
                controller: controller,
                onSearch: onSearch
            ),

            gap12,

            Expanded(
              child: BlocBuilder<ProductsBloc, ProductsState>(
                builder: (context, state) {

                  if(state.status.isLoading){
                    return CircleLoadingWidget();
                  }else if(state.status.isSuccess){
                    if(state.categoryProducts.isNotNullAndNotEmpty){
                      return MasonryGridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12.w,
                        mainAxisSpacing: 12.w,
                        itemCount: state.categoryProducts?.length,
                        itemBuilder: (context, index) {

                          final product = state.categoryProducts![index];

                          return InkWell(
                            onTap: () {
                              Map<String,dynamic> queryParameters = {
                                "slug": product.slug
                              };
                              context.pushNamed(
                                  ProductDetailsPage.name,
                                  queryParameters: queryParameters
                              );
                            },
                            child: ProductItemView(
                              margin: margin0,
                              imageUrl: ApiUrls.imageBaseURL + (product.thumbImage ?? ""),
                              price: (product.offerPrice ?? 0).toDouble(),
                              regularPrice: (product.price ?? 0).toDouble(),
                              productTitle: product.name ?? "N/A",
                              productRating: double.tryParse(product.averageRating ?? ""),
                            ),
                          );
                        },
                      );
                    }else{
                      return EmptyWidget(
                          title: "No Products Found",
                          description: "No products found at the moment"
                      );
                    }
                  } else {
                    return ApiErrorWidget(
                      errorMessage: state.message ?? "Something went wrong",
                      onRetry: getCtgProducts,
                    );
                  }

                },
              ),
            ),

            gap12,

          ],
        ),
      ),
    );
  }
}
