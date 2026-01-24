import 'dart:convert';

import 'package:fluttertask/features/products/domain/entities/category_products_entity.dart';

class CategoryProductsModel {
  final Category? category;
  final List<CategoryProduct>? categoryProducts;

  CategoryProductsModel({
    this.category,
    this.categoryProducts,
  });

  CategoryProductsModel copyWith({
    Category? category,
    List<CategoryProduct>? categoryProducts,
  }) =>
      CategoryProductsModel(
        category: category ?? this.category,
        categoryProducts: categoryProducts ?? this.categoryProducts,
      );

  factory CategoryProductsModel.fromRawJson(String str) => CategoryProductsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CategoryProductsModel.fromJson(Map<String, dynamic> json) => CategoryProductsModel(
    category: json["category"] == null ? null : Category.fromJson(json["category"]),
    categoryProducts: json["products"] == null ? [] : List<CategoryProduct>.from(json["products"]!.map((x) => CategoryProduct.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "category": category?.toJson(),
    "products": categoryProducts == null ? [] : List<dynamic>.from(categoryProducts!.map((x) => x.toJson())),
  };

  CategoryProductsEntity toEntity()=> CategoryProductsEntity(
    category: category,
    categoryProducts: categoryProducts
  );

}

class Category {
  final int? id;
  final String? name;
  final String? slug;
  final String? icon;
  final int? status;
  final String? image;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Category({
    this.id,
    this.name,
    this.slug,
    this.icon,
    this.status,
    this.image,
    this.createdAt,
    this.updatedAt,
  });

  Category copyWith({
    int? id,
    String? name,
    String? slug,
    String? icon,
    int? status,
    String? image,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Category(
        id: id ?? this.id,
        name: name ?? this.name,
        slug: slug ?? this.slug,
        icon: icon ?? this.icon,
        status: status ?? this.status,
        image: image ?? this.image,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory Category.fromRawJson(String str) => Category.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    icon: json["icon"],
    status: json["status"],
    image: json["image"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "icon": icon,
    "status": status,
    "image": image,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class CategoryProduct {
  final int? id;
  final String? name;
  final String? shortName;
  final String? slug;
  final String? thumbImage;
  final int? qty;
  final int? soldQty;
  final double? price;
  final double? offerPrice;
  final int? isUndefine;
  final int? isFeatured;
  final int? newProduct;
  final int? isTop;
  final int? isBest;
  final int? categoryId;
  final int? subCategoryId;
  final int? childCategoryId;
  final int? brandId;
  final String? averageRating;
  final dynamic totalSold;
  final List<ActiveVariant>? activeVariants;

  CategoryProduct({
    this.id,
    this.name,
    this.shortName,
    this.slug,
    this.thumbImage,
    this.qty,
    this.soldQty,
    this.price,
    this.offerPrice,
    this.isUndefine,
    this.isFeatured,
    this.newProduct,
    this.isTop,
    this.isBest,
    this.categoryId,
    this.subCategoryId,
    this.childCategoryId,
    this.brandId,
    this.averageRating,
    this.totalSold,
    this.activeVariants,
  });

  CategoryProduct copyWith({
    int? id,
    String? name,
    String? shortName,
    String? slug,
    String? thumbImage,
    int? qty,
    int? soldQty,
    double? price,
    double? offerPrice,
    int? isUndefine,
    int? isFeatured,
    int? newProduct,
    int? isTop,
    int? isBest,
    int? categoryId,
    int? subCategoryId,
    int? childCategoryId,
    int? brandId,
    String? averageRating,
    dynamic totalSold,
    List<ActiveVariant>? activeVariants,
  }) =>
      CategoryProduct(
        id: id ?? this.id,
        name: name ?? this.name,
        shortName: shortName ?? this.shortName,
        slug: slug ?? this.slug,
        thumbImage: thumbImage ?? this.thumbImage,
        qty: qty ?? this.qty,
        soldQty: soldQty ?? this.soldQty,
        price: price ?? this.price,
        offerPrice: offerPrice ?? this.offerPrice,
        isUndefine: isUndefine ?? this.isUndefine,
        isFeatured: isFeatured ?? this.isFeatured,
        newProduct: newProduct ?? this.newProduct,
        isTop: isTop ?? this.isTop,
        isBest: isBest ?? this.isBest,
        categoryId: categoryId ?? this.categoryId,
        subCategoryId: subCategoryId ?? this.subCategoryId,
        childCategoryId: childCategoryId ?? this.childCategoryId,
        brandId: brandId ?? this.brandId,
        averageRating: averageRating ?? this.averageRating,
        totalSold: totalSold ?? this.totalSold,
        activeVariants: activeVariants ?? this.activeVariants,
      );

  factory CategoryProduct.fromRawJson(String str) => CategoryProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CategoryProduct.fromJson(Map<String, dynamic> json) => CategoryProduct(
    id: json["id"],
    name: json["name"],
    shortName: json["short_name"],
    slug: json["slug"],
    thumbImage: json["thumb_image"],
    qty: json["qty"],
    soldQty: json["sold_qty"],
    price: json["price"]?.toDouble(),
    offerPrice: json["offer_price"]?.toDouble(),
    isUndefine: json["is_undefine"],
    isFeatured: json["is_featured"],
    newProduct: json["new_product"],
    isTop: json["is_top"],
    isBest: json["is_best"],
    categoryId: json["category_id"],
    subCategoryId: json["sub_category_id"],
    childCategoryId: json["child_category_id"],
    brandId: json["brand_id"],
    averageRating: json["averageRating"],
    totalSold: json["totalSold"],
    activeVariants: json["active_variants"] == null ? [] : List<ActiveVariant>.from(json["active_variants"]!.map((x) => ActiveVariant.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "short_name": shortName,
    "slug": slug,
    "thumb_image": thumbImage,
    "qty": qty,
    "sold_qty": soldQty,
    "price": price,
    "offer_price": offerPrice,
    "is_undefine": isUndefine,
    "is_featured": isFeatured,
    "new_product": newProduct,
    "is_top": isTop,
    "is_best": isBest,
    "category_id": categoryId,
    "sub_category_id": subCategoryId,
    "child_category_id": childCategoryId,
    "brand_id": brandId,
    "averageRating": averageRating,
    "totalSold": totalSold,
    "active_variants": activeVariants == null ? [] : List<dynamic>.from(activeVariants!.map((x) => x.toJson())),
  };
}

class ActiveVariant {
  final int? id;
  final String? name;
  final int? productId;
  final List<ActiveVariantItem>? activeVariantItems;

  ActiveVariant({
    this.id,
    this.name,
    this.productId,
    this.activeVariantItems,
  });

  ActiveVariant copyWith({
    int? id,
    String? name,
    int? productId,
    List<ActiveVariantItem>? activeVariantItems,
  }) =>
      ActiveVariant(
        id: id ?? this.id,
        name: name ?? this.name,
        productId: productId ?? this.productId,
        activeVariantItems: activeVariantItems ?? this.activeVariantItems,
      );

  factory ActiveVariant.fromRawJson(String str) => ActiveVariant.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ActiveVariant.fromJson(Map<String, dynamic> json) => ActiveVariant(
    id: json["id"],
    name: json["name"],
    productId: json["product_id"],
    activeVariantItems: json["active_variant_items"] == null ? [] : List<ActiveVariantItem>.from(json["active_variant_items"]!.map((x) => ActiveVariantItem.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "product_id": productId,
    "active_variant_items": activeVariantItems == null ? [] : List<dynamic>.from(activeVariantItems!.map((x) => x.toJson())),
  };
}

class ActiveVariantItem {
  final int? productVariantId;
  final String? name;
  final int? price;
  final int? id;

  ActiveVariantItem({
    this.productVariantId,
    this.name,
    this.price,
    this.id,
  });

  ActiveVariantItem copyWith({
    int? productVariantId,
    String? name,
    int? price,
    int? id,
  }) =>
      ActiveVariantItem(
        productVariantId: productVariantId ?? this.productVariantId,
        name: name ?? this.name,
        price: price ?? this.price,
        id: id ?? this.id,
      );

  factory ActiveVariantItem.fromRawJson(String str) => ActiveVariantItem.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ActiveVariantItem.fromJson(Map<String, dynamic> json) => ActiveVariantItem(
    productVariantId: json["product_variant_id"],
    name: json["name"],
    price: json["price"],
    id: json["id"],
  );

  Map<String, dynamic> toJson() => {
    "product_variant_id": productVariantId,
    "name": name,
    "price": price,
    "id": id,
  };
}
