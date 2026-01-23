import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:fluttertask/core/mock_data/mock_data.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/ui_helpers/margins.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/features/product_details/presentation/pages/product_details_page.dart';
import 'package:fluttertask/widgets/app_bars/primary_app_bar.dart';
import 'package:fluttertask/widgets/item_view/product_item_view.dart';
import 'package:fluttertask/widgets/text_forms/search_text_form_fields.dart';
import 'package:go_router/go_router.dart';

class ProductsPage extends HookWidget {

  static const String path = "/products";
  static const String name = "products";

  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = useTextEditingController();

    void onSearch() {}

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PrimaryAppBar(title: "ALL Products"),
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
              child: MasonryGridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.w,
                itemCount: MockData.dummyProducts.length,
                itemBuilder: (context, index) {

                  Product product = MockData.dummyProducts[index];

                  return InkWell(
                    onTap: () => context.push(ProductDetailsPage.path),
                    child: ProductItemView(
                      margin: margin0,
                      imageUrl: "https://static.vecteezy.com/system/resources/thumbnails/056/102/431/small/futuristic-headphones-with-blue-neon-lights-isolated-on-transparent-background-free-png.png",
                      stock: product.totalStock ?? 0,
                      price: (product.baseMinPrice ?? 0) * (1 - (product.discount ?? 0) / 100),
                      regularPrice: product.baseMinPrice ?? 0,
                      discount: 10,
                      productTitle: product.name ?? "N/A",
                      productRating: product.averageRating,
                      totalReview: product.numReviews,
                      freeDelivery: product.isFreeDelivery,
                      productId: product.id ?? "",
                    ),
                  );

                },
              ),
            )

          ],
        ),
      ),
    );
  }
}
