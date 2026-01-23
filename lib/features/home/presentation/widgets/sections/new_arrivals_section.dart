
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:fluttertask/core/mock_data/mock_data.dart';
import 'package:fluttertask/core/utils/ui_helpers/margins.dart';
import 'package:fluttertask/features/home/presentation/widgets/section_header.dart';
import 'package:fluttertask/features/product_details/presentation/pages/product_details_page.dart';
import 'package:fluttertask/features/products/presentation/pages/products_page.dart';
import 'package:fluttertask/widgets/item_view/product_item_view.dart';
import 'package:go_router/go_router.dart';


class NewArrivalsSection extends HookWidget {
  const NewArrivalsSection({super.key});

  @override
  Widget build(BuildContext context) {


    return Column(
      children: [

        SectionHeader(
          title: "New Arrivals",
          onActionTap: ()=> context.push(ProductsPage.path),
        ),

        MasonryGridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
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
      ],
    );
  }
}
