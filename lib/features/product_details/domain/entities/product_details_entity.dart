import 'package:fluttertask/features/product_details/data/models/product_details_model.dart';

class ProductDetailsEntity {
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

  ProductDetailsEntity({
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
}