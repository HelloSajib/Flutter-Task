import 'package:fluttertask/features/products/data/models/category_products_model.dart';

class CategoryProductsEntity {
  final Category? category;
  final List<CategoryProduct>? categoryProducts;

  CategoryProductsEntity({
    this.category,
    this.categoryProducts,
  });
}