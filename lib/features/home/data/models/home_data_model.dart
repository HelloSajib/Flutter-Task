import 'dart:convert';

import 'package:fluttertask/features/home/domain/entities/home_data_entity.dart';

class HomeDataModel {
  final List<HomepageCategory>? homepageCategories;
  final List<NewArrivalProduct>? newArrivalProducts;

  HomeDataModel({
    this.homepageCategories,
    this.newArrivalProducts,
  });

  HomeDataModel copyWith({
    List<HomepageCategory>? homepageCategories,
    List<NewArrivalProduct>? newArrivalProducts,
  }) =>
      HomeDataModel(
        homepageCategories: homepageCategories ?? this.homepageCategories,
        newArrivalProducts: newArrivalProducts ?? this.newArrivalProducts,
      );

  factory HomeDataModel.fromRawJson(String str) => HomeDataModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory HomeDataModel.fromJson(Map<String, dynamic> json) => HomeDataModel(
    homepageCategories: json["homepage_categories"] == null ? [] : List<HomepageCategory>.from(json["homepage_categories"]!.map((x) => HomepageCategory.fromJson(x))),
    newArrivalProducts: json["newArrivalProducts"] == null ? [] : List<NewArrivalProduct>.from(json["newArrivalProducts"]!.map((x) => NewArrivalProduct.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "homepage_categories": homepageCategories == null ? [] : List<dynamic>.from(homepageCategories!.map((x) => x.toJson())),
    "newArrivalProducts": newArrivalProducts == null ? [] : List<dynamic>.from(newArrivalProducts!.map((x) => x.toJson())),
  };

  HomeDataEntity toEntity()=> HomeDataEntity(
    homepageCategories: homepageCategories,
    newArrivalProducts: newArrivalProducts,
  );

}

class HomepageCategory {
  final int? id;
  final String? name;
  final String? slug;
  final String? icon;
  final String? image;

  HomepageCategory({
    this.id,
    this.name,
    this.slug,
    this.icon,
    this.image,
  });

  HomepageCategory copyWith({
    int? id,
    String? name,
    String? slug,
    String? icon,
    String? image,
  }) =>
      HomepageCategory(
        id: id ?? this.id,
        name: name ?? this.name,
        slug: slug ?? this.slug,
        icon: icon ?? this.icon,
        image: image ?? this.image,
      );

  factory HomepageCategory.fromRawJson(String str) => HomepageCategory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory HomepageCategory.fromJson(Map<String, dynamic> json) => HomepageCategory(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    icon: json["icon"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "icon": icon,
    "image": image,
  };
}

class NewArrivalProduct {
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

  NewArrivalProduct({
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

  NewArrivalProduct copyWith({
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
      NewArrivalProduct(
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

  factory NewArrivalProduct.fromRawJson(String str) => NewArrivalProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory NewArrivalProduct.fromJson(Map<String, dynamic> json) => NewArrivalProduct(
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
