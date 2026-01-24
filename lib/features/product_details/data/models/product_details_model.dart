import 'dart:convert';

import 'package:fluttertask/features/product_details/domain/entities/product_details_entity.dart';

class ProductDetailsModel {
  final Product? product;
  final List<Gallery>? gallery;
  final String? tags;
  final int? totalProductReviewQty;
  final int? totalReview;
  final List<dynamic>? productReviews;
  final List<dynamic>? specifications;
  final RecaptchaSetting? recaptchaSetting;
  final List<RelatedProduct>? relatedProducts;
  final DefaultProfile? defaultProfile;
  final bool? isSellerProduct;
  final dynamic seller;
  final int? sellerTotalProducts;
  final List<dynamic>? thisSellerProducts;
  final int? sellerReviewQty;
  final int? sellerTotalReview;

  ProductDetailsModel({
    this.product,
    this.gallery,
    this.tags,
    this.totalProductReviewQty,
    this.totalReview,
    this.productReviews,
    this.specifications,
    this.recaptchaSetting,
    this.relatedProducts,
    this.defaultProfile,
    this.isSellerProduct,
    this.seller,
    this.sellerTotalProducts,
    this.thisSellerProducts,
    this.sellerReviewQty,
    this.sellerTotalReview,
  });

  ProductDetailsModel copyWith({
    Product? product,
    List<Gallery>? gallery,
    String? tags,
    int? totalProductReviewQty,
    int? totalReview,
    List<dynamic>? productReviews,
    List<dynamic>? specifications,
    RecaptchaSetting? recaptchaSetting,
    List<RelatedProduct>? relatedProducts,
    DefaultProfile? defaultProfile,
    bool? isSellerProduct,
    dynamic seller,
    int? sellerTotalProducts,
    List<dynamic>? thisSellerProducts,
    int? sellerReviewQty,
    int? sellerTotalReview,
  }) =>
      ProductDetailsModel(
        product: product ?? this.product,
        gallery: gallery ?? this.gallery,
        tags: tags ?? this.tags,
        totalProductReviewQty: totalProductReviewQty ?? this.totalProductReviewQty,
        totalReview: totalReview ?? this.totalReview,
        productReviews: productReviews ?? this.productReviews,
        specifications: specifications ?? this.specifications,
        recaptchaSetting: recaptchaSetting ?? this.recaptchaSetting,
        relatedProducts: relatedProducts ?? this.relatedProducts,
        defaultProfile: defaultProfile ?? this.defaultProfile,
        isSellerProduct: isSellerProduct ?? this.isSellerProduct,
        seller: seller ?? this.seller,
        sellerTotalProducts: sellerTotalProducts ?? this.sellerTotalProducts,
        thisSellerProducts: thisSellerProducts ?? this.thisSellerProducts,
        sellerReviewQty: sellerReviewQty ?? this.sellerReviewQty,
        sellerTotalReview: sellerTotalReview ?? this.sellerTotalReview,
      );

  factory ProductDetailsModel.fromRawJson(String str) => ProductDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) => ProductDetailsModel(
    product: json["product"] == null ? null : Product.fromJson(json["product"]),
    gallery: json["gellery"] == null ? [] : List<Gallery>.from(json["gellery"]!.map((x) => Gallery.fromJson(x))),
    tags: json["tags"],
    totalProductReviewQty: json["totalProductReviewQty"],
    totalReview: json["totalReview"],
    productReviews: json["productReviews"] == null ? [] : List<dynamic>.from(json["productReviews"]!.map((x) => x)),
    specifications: json["specifications"] == null ? [] : List<dynamic>.from(json["specifications"]!.map((x) => x)),
    recaptchaSetting: json["recaptchaSetting"] == null ? null : RecaptchaSetting.fromJson(json["recaptchaSetting"]),
    relatedProducts: json["relatedProducts"] == null ? [] : List<RelatedProduct>.from(json["relatedProducts"]!.map((x) => RelatedProduct.fromJson(x))),
    defaultProfile: json["defaultProfile"] == null ? null : DefaultProfile.fromJson(json["defaultProfile"]),
    isSellerProduct: json["is_seller_product"],
    seller: json["seller"],
    sellerTotalProducts: json["sellerTotalProducts"],
    thisSellerProducts: json["this_seller_products"] == null ? [] : List<dynamic>.from(json["this_seller_products"]!.map((x) => x)),
    sellerReviewQty: json["sellerReviewQty"],
    sellerTotalReview: json["sellerTotalReview"],
  );

  Map<String, dynamic> toJson() => {
    "product": product?.toJson(),
    "gellery": gallery == null ? [] : List<dynamic>.from(gallery!.map((x) => x.toJson())),
    "tags": tags,
    "totalProductReviewQty": totalProductReviewQty,
    "totalReview": totalReview,
    "productReviews": productReviews == null ? [] : List<dynamic>.from(productReviews!.map((x) => x)),
    "specifications": specifications == null ? [] : List<dynamic>.from(specifications!.map((x) => x)),
    "recaptchaSetting": recaptchaSetting?.toJson(),
    "relatedProducts": relatedProducts == null ? [] : List<dynamic>.from(relatedProducts!.map((x) => x.toJson())),
    "defaultProfile": defaultProfile?.toJson(),
    "is_seller_product": isSellerProduct,
    "seller": seller,
    "sellerTotalProducts": sellerTotalProducts,
    "this_seller_products": thisSellerProducts == null ? [] : List<dynamic>.from(thisSellerProducts!.map((x) => x)),
    "sellerReviewQty": sellerReviewQty,
    "sellerTotalReview": sellerTotalReview,
  };


  ProductDetailsEntity toEntity()=> ProductDetailsEntity(
    product: product,
    gallery: gallery,
    tags: tags,
    totalProductReviewQty: totalProductReviewQty,
    totalReview: totalReview,
    productReviews: productReviews,
    specifications: specifications,
    recaptchaSetting: recaptchaSetting,
    relatedProducts: relatedProducts,
    defaultProfile: defaultProfile,
    isSellerProduct: isSellerProduct,
    seller: seller,
    sellerTotalProducts: sellerTotalProducts,
    thisSellerProducts: thisSellerProducts,
    sellerReviewQty: sellerReviewQty,
    sellerTotalReview: sellerTotalReview,
  );

}

class DefaultProfile {
  final String? image;

  DefaultProfile({
    this.image,
  });

  DefaultProfile copyWith({
    String? image,
  }) =>
      DefaultProfile(
        image: image ?? this.image,
      );

  factory DefaultProfile.fromRawJson(String str) => DefaultProfile.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DefaultProfile.fromJson(Map<String, dynamic> json) => DefaultProfile(
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "image": image,
  };
}

class Gallery {
  final int? id;
  final int? productId;
  final String? image;
  final int? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Gallery({
    this.id,
    this.productId,
    this.image,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  Gallery copyWith({
    int? id,
    int? productId,
    String? image,
    int? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Gallery(
        id: id ?? this.id,
        productId: productId ?? this.productId,
        image: image ?? this.image,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory Gallery.fromRawJson(String str) => Gallery.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Gallery.fromJson(Map<String, dynamic> json) => Gallery(
    id: json["id"],
    productId: json["product_id"],
    image: json["image"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "product_id": productId,
    "image": image,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class Product {
  final int? id;
  final String? name;
  final String? shortName;
  final String? slug;
  final String? thumbImage;
  final int? vendorId;
  final int? categoryId;
  final int? subCategoryId;
  final int? childCategoryId;
  final int? brandId;
  final int? qty;
  final String? weight;
  final int? soldQty;
  final String? shortDescription;
  final String? longDescription;
  final dynamic videoLink;
  final dynamic sku;
  final String? seoTitle;
  final String? seoDescription;
  final int? price;
  final int? offerPrice;
  final dynamic tags;
  final int? showHomepage;
  final int? isUndefine;
  final int? isFeatured;
  final int? newProduct;
  final int? isTop;
  final int? isBest;
  final int? status;
  final int? isSpecification;
  final int? approveByAdmin;
  final IsBundleProduct? isBundleProduct;
  final String? bundleProducts;
  final BundleProductOfferType? bundleProductOfferType;
  final String? bundleProductOffer;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? averageRating;
  final String? totalSold;
  final Brand? category;
  final Brand? brand;
  final List<dynamic>? activeVariants;
  final List<dynamic>? avgReview;

  Product({
    this.id,
    this.name,
    this.shortName,
    this.slug,
    this.thumbImage,
    this.vendorId,
    this.categoryId,
    this.subCategoryId,
    this.childCategoryId,
    this.brandId,
    this.qty,
    this.weight,
    this.soldQty,
    this.shortDescription,
    this.longDescription,
    this.videoLink,
    this.sku,
    this.seoTitle,
    this.seoDescription,
    this.price,
    this.offerPrice,
    this.tags,
    this.showHomepage,
    this.isUndefine,
    this.isFeatured,
    this.newProduct,
    this.isTop,
    this.isBest,
    this.status,
    this.isSpecification,
    this.approveByAdmin,
    this.isBundleProduct,
    this.bundleProducts,
    this.bundleProductOfferType,
    this.bundleProductOffer,
    this.createdAt,
    this.updatedAt,
    this.averageRating,
    this.totalSold,
    this.category,
    this.brand,
    this.activeVariants,
    this.avgReview,
  });

  Product copyWith({
    int? id,
    String? name,
    String? shortName,
    String? slug,
    String? thumbImage,
    int? vendorId,
    int? categoryId,
    int? subCategoryId,
    int? childCategoryId,
    int? brandId,
    int? qty,
    String? weight,
    int? soldQty,
    String? shortDescription,
    String? longDescription,
    dynamic videoLink,
    dynamic sku,
    String? seoTitle,
    String? seoDescription,
    int? price,
    int? offerPrice,
    dynamic tags,
    int? showHomepage,
    int? isUndefine,
    int? isFeatured,
    int? newProduct,
    int? isTop,
    int? isBest,
    int? status,
    int? isSpecification,
    int? approveByAdmin,
    IsBundleProduct? isBundleProduct,
    String? bundleProducts,
    BundleProductOfferType? bundleProductOfferType,
    String? bundleProductOffer,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? averageRating,
    String? totalSold,
    Brand? category,
    Brand? brand,
    List<dynamic>? activeVariants,
    List<dynamic>? avgReview,
  }) =>
      Product(
        id: id ?? this.id,
        name: name ?? this.name,
        shortName: shortName ?? this.shortName,
        slug: slug ?? this.slug,
        thumbImage: thumbImage ?? this.thumbImage,
        vendorId: vendorId ?? this.vendorId,
        categoryId: categoryId ?? this.categoryId,
        subCategoryId: subCategoryId ?? this.subCategoryId,
        childCategoryId: childCategoryId ?? this.childCategoryId,
        brandId: brandId ?? this.brandId,
        qty: qty ?? this.qty,
        weight: weight ?? this.weight,
        soldQty: soldQty ?? this.soldQty,
        shortDescription: shortDescription ?? this.shortDescription,
        longDescription: longDescription ?? this.longDescription,
        videoLink: videoLink ?? this.videoLink,
        sku: sku ?? this.sku,
        seoTitle: seoTitle ?? this.seoTitle,
        seoDescription: seoDescription ?? this.seoDescription,
        price: price ?? this.price,
        offerPrice: offerPrice ?? this.offerPrice,
        tags: tags ?? this.tags,
        showHomepage: showHomepage ?? this.showHomepage,
        isUndefine: isUndefine ?? this.isUndefine,
        isFeatured: isFeatured ?? this.isFeatured,
        newProduct: newProduct ?? this.newProduct,
        isTop: isTop ?? this.isTop,
        isBest: isBest ?? this.isBest,
        status: status ?? this.status,
        isSpecification: isSpecification ?? this.isSpecification,
        approveByAdmin: approveByAdmin ?? this.approveByAdmin,
        isBundleProduct: isBundleProduct ?? this.isBundleProduct,
        bundleProducts: bundleProducts ?? this.bundleProducts,
        bundleProductOfferType: bundleProductOfferType ?? this.bundleProductOfferType,
        bundleProductOffer: bundleProductOffer ?? this.bundleProductOffer,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        averageRating: averageRating ?? this.averageRating,
        totalSold: totalSold ?? this.totalSold,
        category: category ?? this.category,
        brand: brand ?? this.brand,
        activeVariants: activeVariants ?? this.activeVariants,
        avgReview: avgReview ?? this.avgReview,
      );

  factory Product.fromRawJson(String str) => Product.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    name: json["name"],
    shortName: json["short_name"],
    slug: json["slug"],
    thumbImage: json["thumb_image"],
    vendorId: json["vendor_id"],
    categoryId: json["category_id"],
    subCategoryId: json["sub_category_id"],
    childCategoryId: json["child_category_id"],
    brandId: json["brand_id"],
    qty: json["qty"],
    weight: json["weight"],
    soldQty: json["sold_qty"],
    shortDescription: json["short_description"],
    longDescription: json["long_description"],
    videoLink: json["video_link"],
    sku: json["sku"],
    seoTitle: json["seo_title"],
    seoDescription: json["seo_description"],
    price: json["price"],
    offerPrice: json["offer_price"],
    tags: json["tags"],
    showHomepage: json["show_homepage"],
    isUndefine: json["is_undefine"],
    isFeatured: json["is_featured"],
    newProduct: json["new_product"],
    isTop: json["is_top"],
    isBest: json["is_best"],
    status: json["status"],
    isSpecification: json["is_specification"],
    approveByAdmin: json["approve_by_admin"],
    isBundleProduct: isBundleProductValues.map[json["is_bundle_product"]]!,
    bundleProducts: json["bundle_products"],
    bundleProductOfferType: bundleProductOfferTypeValues.map[json["bundle_product_offer_type"]]!,
    bundleProductOffer: json["bundle_product_offer"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    averageRating: json["averageRating"],
    totalSold: json["totalSold"]?.toString(),
    category: json["category"] == null ? null : Brand.fromJson(json["category"]),
    brand: json["brand"] == null ? null : Brand.fromJson(json["brand"]),
    activeVariants: json["active_variants"] == null ? [] : List<dynamic>.from(json["active_variants"]!.map((x) => x)),
    avgReview: json["avg_review"] == null ? [] : List<dynamic>.from(json["avg_review"]!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "short_name": shortName,
    "slug": slug,
    "thumb_image": thumbImage,
    "vendor_id": vendorId,
    "category_id": categoryId,
    "sub_category_id": subCategoryId,
    "child_category_id": childCategoryId,
    "brand_id": brandId,
    "qty": qty,
    "weight": weight,
    "sold_qty": soldQty,
    "short_description": shortDescription,
    "long_description": longDescription,
    "video_link": videoLink,
    "sku": sku,
    "seo_title": seoTitle,
    "seo_description": seoDescription,
    "price": price,
    "offer_price": offerPrice,
    "tags": tags,
    "show_homepage": showHomepage,
    "is_undefine": isUndefine,
    "is_featured": isFeatured,
    "new_product": newProduct,
    "is_top": isTop,
    "is_best": isBest,
    "status": status,
    "is_specification": isSpecification,
    "approve_by_admin": approveByAdmin,
    "is_bundle_product": isBundleProductValues.reverse[isBundleProduct],
    "bundle_products": bundleProducts,
    "bundle_product_offer_type": bundleProductOfferTypeValues.reverse[bundleProductOfferType],
    "bundle_product_offer": bundleProductOffer,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "averageRating": averageRating,
    "totalSold": totalSold,
    "category": category?.toJson(),
    "brand": brand?.toJson(),
    "active_variants": activeVariants == null ? [] : List<dynamic>.from(activeVariants!.map((x) => x)),
    "avg_review": avgReview == null ? [] : List<dynamic>.from(avgReview!.map((x) => x)),
  };
}

class Brand {
  final int? id;
  final String? name;
  final String? slug;
  final String? logo;
  final int? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? icon;
  final String? image;

  Brand({
    this.id,
    this.name,
    this.slug,
    this.logo,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.icon,
    this.image,
  });

  Brand copyWith({
    int? id,
    String? name,
    String? slug,
    String? logo,
    int? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? icon,
    String? image,
  }) =>
      Brand(
        id: id ?? this.id,
        name: name ?? this.name,
        slug: slug ?? this.slug,
        logo: logo ?? this.logo,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        icon: icon ?? this.icon,
        image: image ?? this.image,
      );

  factory Brand.fromRawJson(String str) => Brand.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    logo: json["logo"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    icon: json["icon"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "logo": logo,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "icon": icon,
    "image": image,
  };
}

enum BundleProductOfferType {
  FIXED,
  PERCENTAGE
}

final bundleProductOfferTypeValues = EnumValues({
  "fixed": BundleProductOfferType.FIXED,
  "percentage": BundleProductOfferType.PERCENTAGE
});

enum IsBundleProduct {
  NO,
  YES
}

final isBundleProductValues = EnumValues({
  "no": IsBundleProduct.NO,
  "yes": IsBundleProduct.YES
});

class RecaptchaSetting {
  final int? id;
  final String? siteKey;
  final String? secretKey;
  final int? status;
  final dynamic createdAt;
  final DateTime? updatedAt;

  RecaptchaSetting({
    this.id,
    this.siteKey,
    this.secretKey,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  RecaptchaSetting copyWith({
    int? id,
    String? siteKey,
    String? secretKey,
    int? status,
    dynamic createdAt,
    DateTime? updatedAt,
  }) =>
      RecaptchaSetting(
        id: id ?? this.id,
        siteKey: siteKey ?? this.siteKey,
        secretKey: secretKey ?? this.secretKey,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory RecaptchaSetting.fromRawJson(String str) => RecaptchaSetting.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RecaptchaSetting.fromJson(Map<String, dynamic> json) => RecaptchaSetting(
    id: json["id"],
    siteKey: json["site_key"],
    secretKey: json["secret_key"],
    status: json["status"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "site_key": siteKey,
    "secret_key": secretKey,
    "status": status,
    "created_at": createdAt,
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class RelatedProduct {
  final int? id;
  final String? name;
  final String? shortName;
  final String? slug;
  final String? thumbImage;
  final int? vendorId;
  final int? categoryId;
  final int? subCategoryId;
  final int? childCategoryId;
  final int? brandId;
  final int? qty;
  final String? weight;
  final int? soldQty;
  final String? shortDescription;
  final String? longDescription;
  final dynamic videoLink;
  final String? sku;
  final String? seoTitle;
  final String? seoDescription;
  final double? price;
  final double? offerPrice;
  final dynamic tags;
  final int? showHomepage;
  final int? isUndefine;
  final int? isFeatured;
  final int? newProduct;
  final int? isTop;
  final int? isBest;
  final int? status;
  final int? isSpecification;
  final int? approveByAdmin;
  final IsBundleProduct? isBundleProduct;
  final String? bundleProducts;
  final BundleProductOfferType? bundleProductOfferType;
  final String? bundleProductOffer;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? averageRating;
  final dynamic totalSold;
  final List<dynamic>? activeVariants;

  RelatedProduct({
    this.id,
    this.name,
    this.shortName,
    this.slug,
    this.thumbImage,
    this.vendorId,
    this.categoryId,
    this.subCategoryId,
    this.childCategoryId,
    this.brandId,
    this.qty,
    this.weight,
    this.soldQty,
    this.shortDescription,
    this.longDescription,
    this.videoLink,
    this.sku,
    this.seoTitle,
    this.seoDescription,
    this.price,
    this.offerPrice,
    this.tags,
    this.showHomepage,
    this.isUndefine,
    this.isFeatured,
    this.newProduct,
    this.isTop,
    this.isBest,
    this.status,
    this.isSpecification,
    this.approveByAdmin,
    this.isBundleProduct,
    this.bundleProducts,
    this.bundleProductOfferType,
    this.bundleProductOffer,
    this.createdAt,
    this.updatedAt,
    this.averageRating,
    this.totalSold,
    this.activeVariants,
  });

  RelatedProduct copyWith({
    int? id,
    String? name,
    String? shortName,
    String? slug,
    String? thumbImage,
    int? vendorId,
    int? categoryId,
    int? subCategoryId,
    int? childCategoryId,
    int? brandId,
    int? qty,
    String? weight,
    int? soldQty,
    String? shortDescription,
    String? longDescription,
    dynamic videoLink,
    String? sku,
    String? seoTitle,
    String? seoDescription,
    double? price,
    double? offerPrice,
    dynamic tags,
    int? showHomepage,
    int? isUndefine,
    int? isFeatured,
    int? newProduct,
    int? isTop,
    int? isBest,
    int? status,
    int? isSpecification,
    int? approveByAdmin,
    IsBundleProduct? isBundleProduct,
    String? bundleProducts,
    BundleProductOfferType? bundleProductOfferType,
    String? bundleProductOffer,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? averageRating,
    dynamic totalSold,
    List<dynamic>? activeVariants,
  }) =>
      RelatedProduct(
        id: id ?? this.id,
        name: name ?? this.name,
        shortName: shortName ?? this.shortName,
        slug: slug ?? this.slug,
        thumbImage: thumbImage ?? this.thumbImage,
        vendorId: vendorId ?? this.vendorId,
        categoryId: categoryId ?? this.categoryId,
        subCategoryId: subCategoryId ?? this.subCategoryId,
        childCategoryId: childCategoryId ?? this.childCategoryId,
        brandId: brandId ?? this.brandId,
        qty: qty ?? this.qty,
        weight: weight ?? this.weight,
        soldQty: soldQty ?? this.soldQty,
        shortDescription: shortDescription ?? this.shortDescription,
        longDescription: longDescription ?? this.longDescription,
        videoLink: videoLink ?? this.videoLink,
        sku: sku ?? this.sku,
        seoTitle: seoTitle ?? this.seoTitle,
        seoDescription: seoDescription ?? this.seoDescription,
        price: price ?? this.price,
        offerPrice: offerPrice ?? this.offerPrice,
        tags: tags ?? this.tags,
        showHomepage: showHomepage ?? this.showHomepage,
        isUndefine: isUndefine ?? this.isUndefine,
        isFeatured: isFeatured ?? this.isFeatured,
        newProduct: newProduct ?? this.newProduct,
        isTop: isTop ?? this.isTop,
        isBest: isBest ?? this.isBest,
        status: status ?? this.status,
        isSpecification: isSpecification ?? this.isSpecification,
        approveByAdmin: approveByAdmin ?? this.approveByAdmin,
        isBundleProduct: isBundleProduct ?? this.isBundleProduct,
        bundleProducts: bundleProducts ?? this.bundleProducts,
        bundleProductOfferType: bundleProductOfferType ?? this.bundleProductOfferType,
        bundleProductOffer: bundleProductOffer ?? this.bundleProductOffer,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        averageRating: averageRating ?? this.averageRating,
        totalSold: totalSold ?? this.totalSold,
        activeVariants: activeVariants ?? this.activeVariants,
      );

  factory RelatedProduct.fromRawJson(String str) => RelatedProduct.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RelatedProduct.fromJson(Map<String, dynamic> json) => RelatedProduct(
    id: json["id"],
    name: json["name"],
    shortName: json["short_name"],
    slug: json["slug"],
    thumbImage: json["thumb_image"],
    vendorId: json["vendor_id"],
    categoryId: json["category_id"],
    subCategoryId: json["sub_category_id"],
    childCategoryId: json["child_category_id"],
    brandId: json["brand_id"],
    qty: json["qty"],
    weight: json["weight"],
    soldQty: json["sold_qty"],
    shortDescription: json["short_description"],
    longDescription: json["long_description"],
    videoLink: json["video_link"],
    sku: json["sku"],
    seoTitle: json["seo_title"],
    seoDescription: json["seo_description"],
    price: json["price"]?.toDouble(),
    offerPrice: json["offer_price"]?.toDouble(),
    tags: json["tags"],
    showHomepage: json["show_homepage"],
    isUndefine: json["is_undefine"],
    isFeatured: json["is_featured"],
    newProduct: json["new_product"],
    isTop: json["is_top"],
    isBest: json["is_best"],
    status: json["status"],
    isSpecification: json["is_specification"],
    approveByAdmin: json["approve_by_admin"],
    isBundleProduct: isBundleProductValues.map[json["is_bundle_product"]]!,
    bundleProducts: json["bundle_products"],
    bundleProductOfferType: bundleProductOfferTypeValues.map[json["bundle_product_offer_type"]]!,
    bundleProductOffer: json["bundle_product_offer"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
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
    "vendor_id": vendorId,
    "category_id": categoryId,
    "sub_category_id": subCategoryId,
    "child_category_id": childCategoryId,
    "brand_id": brandId,
    "qty": qty,
    "weight": weight,
    "sold_qty": soldQty,
    "short_description": shortDescription,
    "long_description": longDescription,
    "video_link": videoLink,
    "sku": sku,
    "seo_title": seoTitle,
    "seo_description": seoDescription,
    "price": price,
    "offer_price": offerPrice,
    "tags": tags,
    "show_homepage": showHomepage,
    "is_undefine": isUndefine,
    "is_featured": isFeatured,
    "new_product": newProduct,
    "is_top": isTop,
    "is_best": isBest,
    "status": status,
    "is_specification": isSpecification,
    "approve_by_admin": approveByAdmin,
    "is_bundle_product": isBundleProductValues.reverse[isBundleProduct],
    "bundle_products": bundleProducts,
    "bundle_product_offer_type": bundleProductOfferTypeValues.reverse[bundleProductOfferType],
    "bundle_product_offer": bundleProductOffer,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "averageRating": averageRating,
    "totalSold": totalSold,
    "active_variants": activeVariants == null ? [] : List<dynamic>.from(activeVariants!.map((x) => x)),
  };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
