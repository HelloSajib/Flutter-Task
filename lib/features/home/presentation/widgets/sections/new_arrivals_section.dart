
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:fluttertask/core/utils/ui_helpers/margins.dart';
import 'package:fluttertask/features/home/presentation/widgets/section_header.dart';
import 'package:fluttertask/widgets/item_view/product_item_view.dart';

// A dummy Product class. Replace with your actual Product model.
class Product {
  final String? id;
  final String? category;
  final String? subCategory;
  final List<String>? images;
  final int? totalStock;
  final double? baseMinPrice;
  final String? campaign;
  final double? discount;
  final String? name;
  final double? averageRating;
  final int? numReviews;
  final bool? isFreeDelivery;

  Product({
    this.id,
    this.category,
    this.subCategory,
    this.images,
    this.totalStock,
    this.baseMinPrice,
    this.campaign,
    this.discount,
    this.name,
    this.averageRating,
    this.numReviews,
    this.isFreeDelivery,
  });
}

class NewArrivalsSection extends HookWidget {
  const NewArrivalsSection({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy product data
    final List<Product> dummyProducts = [
      Product(
        id: "1",
        name: "Elegant Watch",
        images: ["/placeholder.jpg"],
        baseMinPrice: 250.0,
        discount: 10,
        averageRating: 4.5,
        numReviews: 65,
        totalStock: 15,
        isFreeDelivery: true,
        category: "Electronics",
        subCategory: "Wearables",
        campaign: null,
      ),
      Product(
        id: "2",
        name: "Leather Wallet",
        images: ["/placeholder.jpg"],
        baseMinPrice: 75.0,
        discount: 15,
        averageRating: 4.8,
        numReviews: 120,
        totalStock: 30,
        isFreeDelivery: false,
        category: "Accessories",
        subCategory: "Men's Fashion",
        campaign: "special",
      ),
      Product(
        id: "3",
        name: "Wireless Headphones",
        images: ["/placeholder.jpg"],
        baseMinPrice: 150.0,
        discount: 20,
        averageRating: 4.7,
        numReviews: 250,
        totalStock: 25,
        isFreeDelivery: true,
        category: "Electronics",
        subCategory: "Audio",
        campaign: null,
      ),
      Product(
        id: "4",
        name: "Stylish Sunglasses",
        images: ["/placeholder.jpg"],
        baseMinPrice: 120.0,
        discount: 5,
        averageRating: 4.6,
        numReviews: 90,
        totalStock: 40,
        isFreeDelivery: false,
        category: "Accessories",
        subCategory: "Eyewear",
        campaign: "special",
      ),
    ];

    return Column(
      children: [
        SectionHeader(
          title: "New Arrivals",
          onActionTap: () {
            // TODO: Implement navigation
          },
        ),
        MasonryGridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 12.w,
          itemCount: dummyProducts.length,
          itemBuilder: (context, index) {
            Product product = dummyProducts[index];

            return InkWell(
              onTap: () {
                // TODO: Implement navigation to product details
              },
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
