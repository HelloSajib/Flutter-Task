
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/ui_helpers/decoration.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/features/home/presentation/widgets/item_view/category_item_view.dart';
import 'package:fluttertask/widgets/app_bars/primary_app_bar.dart';

// Dummy Category class. Replace with your actual Category model if needed.
class Category {
  final String id;
  final String name;
  final String icon;

  Category({required this.id, required this.name, required this.icon});
}

class CategoriesPage extends HookWidget {

  static String get path => "/categories";
  static String get name => "categories";

  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy category data
    final List<Category> dummyCategories = [
      Category(id: "1", name: "Electronics", icon: "electronics_icon.png"),
      Category(id: "2", name: "Fashion", icon: "fashion_icon.png"),
      Category(id: "3", name: "Home", icon: "home_icon.png"),
      Category(id: "4", name: "Beauty", icon: "beauty_icon.png"),
      Category(id: "5", name: "Sports", icon: "sports_icon.png"),
      Category(id: "6", name: "Toys", icon: "toys_icon.png"),
      Category(id: "7", name: "Books", icon: "books_icon.png"),
      Category(id: "8", name: "Groceries", icon: "groceries_icon.png"),
    ];

    return Scaffold(
      appBar: PrimaryAppBar(title: "Categories"),
      body: SafeArea(
        child: Container(
          width: 1.sw,
          height: 1.sh,
          padding: padding24,
          child: MasonryGridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            crossAxisSpacing: 5.w,
            mainAxisSpacing: 15.h,
            itemCount: dummyCategories.length,
            itemBuilder: (context, index) {
              Category category = dummyCategories[index];
              return InkWell(
                onTap: () {
                  // TODO: Implement navigation to category products page
                },
                child: CategoryItemView(
                  name: category.name,
                  image: "https://www.pngall.com/wp-content/uploads/5/Category-PNG-Image.png", // Using a placeholder image
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
