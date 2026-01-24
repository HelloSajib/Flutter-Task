import 'dart:convert';

import 'package:fluttertask/features/products/domain/entities/products_entity.dart';

class ProductsModel {
  final ProductsData? productsData;

  ProductsModel({
    this.productsData,
  });

  ProductsModel copyWith({
    ProductsData? productsData,
  }) =>
      ProductsModel(
        productsData: productsData ?? this.productsData,
      );

  factory ProductsModel.fromRawJson(String str) => ProductsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductsModel.fromJson(Map<String, dynamic> json) => ProductsModel(
    productsData: json["products"] == null ? null : ProductsData.fromJson(json["products"]),
  );

  Map<String, dynamic> toJson() => {
    "products": productsData?.toJson(),
  };

  ProductsEntity toEntity()=> ProductsEntity(
    productsData: productsData
  );

}

class ProductsData {
  final int? currentPage;
  final List<Product>? products;
  final String? firstPageUrl;
  final int? from;
  final int? lastPage;
  final String? lastPageUrl;
  final List<Link>? links;
  final String? nextPageUrl;
  final String? path;
  final int? perPage;
  final dynamic prevPageUrl;
  final int? to;
  final int? total;

  ProductsData({
    this.currentPage,
    this.products,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  ProductsData copyWith({
    int? currentPage,
    List<Product>? data,
    String? firstPageUrl,
    int? from,
    int? lastPage,
    String? lastPageUrl,
    List<Link>? links,
    String? nextPageUrl,
    String? path,
    int? perPage,
    dynamic prevPageUrl,
    int? to,
    int? total,
  }) =>
      ProductsData(
        currentPage: currentPage ?? this.currentPage,
        products: data ?? this.products,
        firstPageUrl: firstPageUrl ?? this.firstPageUrl,
        from: from ?? this.from,
        lastPage: lastPage ?? this.lastPage,
        lastPageUrl: lastPageUrl ?? this.lastPageUrl,
        links: links ?? this.links,
        nextPageUrl: nextPageUrl ?? this.nextPageUrl,
        path: path ?? this.path,
        perPage: perPage ?? this.perPage,
        prevPageUrl: prevPageUrl ?? this.prevPageUrl,
        to: to ?? this.to,
        total: total ?? this.total,
      );

  factory ProductsData.fromRawJson(String str) => ProductsData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductsData.fromJson(Map<String, dynamic> json) => ProductsData(
    currentPage: json["current_page"],
    products: json["data"] == null ? [] : List<Product>.from(json["data"]!.map((x) => Product.fromJson(x))),
    firstPageUrl: json["first_page_url"],
    from: json["from"],
    lastPage: json["last_page"],
    lastPageUrl: json["last_page_url"],
    links: json["links"] == null ? [] : List<Link>.from(json["links"]!.map((x) => Link.fromJson(x))),
    nextPageUrl: json["next_page_url"],
    path: json["path"],
    perPage: json["per_page"],
    prevPageUrl: json["prev_page_url"],
    to: json["to"],
    total: json["total"],
  );

  Map<String, dynamic> toJson() => {
    "current_page": currentPage,
    "data": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
    "first_page_url": firstPageUrl,
    "from": from,
    "last_page": lastPage,
    "last_page_url": lastPageUrl,
    "links": links == null ? [] : List<dynamic>.from(links!.map((x) => x.toJson())),
    "next_page_url": nextPageUrl,
    "path": path,
    "per_page": perPage,
    "prev_page_url": prevPageUrl,
    "to": to,
    "total": total,
  };
}

class Product {
  final int? id;
  final String? name;
  final String? shortName;
  final String? slug;
  final String? thumbImage;
  final int? qty;
  final int? soldQty;
  final int? price;
  final int? offerPrice;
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
  final List<dynamic>? activeVariants;

  Product({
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

  Product copyWith({
    int? id,
    String? name,
    String? shortName,
    String? slug,
    String? thumbImage,
    int? qty,
    int? soldQty,
    int? price,
    int? offerPrice,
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
    List<dynamic>? activeVariants,
  }) =>
      Product(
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

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    name: json["name"],
    shortName: json["short_name"],
    slug: json["slug"],
    thumbImage: json["thumb_image"],
    qty: json["qty"],
    soldQty: json["sold_qty"],
    price: json["price"],
    offerPrice: json["offer_price"],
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
    activeVariants: json["active_variants"] == null ? [] : List<dynamic>.from(json["active_variants"]!.map((x) => x)),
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
    "active_variants": activeVariants == null ? [] : List<dynamic>.from(activeVariants!.map((x) => x)),
  };
}

class Link {
  final String? url;
  final String? label;
  final bool? active;

  Link({
    this.url,
    this.label,
    this.active,
  });

  Link copyWith({
    String? url,
    String? label,
    bool? active,
  }) =>
      Link(
        url: url ?? this.url,
        label: label ?? this.label,
        active: active ?? this.active,
      );

  factory Link.fromRawJson(String str) => Link.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Link.fromJson(Map<String, dynamic> json) => Link(
    url: json["url"],
    label: json["label"],
    active: json["active"],
  );

  Map<String, dynamic> toJson() => {
    "url": url,
    "label": label,
    "active": active,
  };
}
