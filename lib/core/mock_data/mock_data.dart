


class MockData {
  const MockData._();

  static String dummyImage = "https://static.vecteezy.com/system/resources/thumbnails/050/967/620/small_2x/many-dishes-of-prepared-food-sitting-on-a-wooden-table-photo.jpg";

  static String dummyProductDescription = """<p><span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; text-align: justify;\">There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don't look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn't anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.&nbsp;</span><span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; text-align: justify; background-color: transparent;\">There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don't look even slightly believable. If you are going to use a passage of Lorem Ipsum, you need to be sure there isn't anything embarrassing hidden in the middle of text. All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary, making this the first true generator on the Internet.</span><span style=\"color: rgb(0, 0, 0); font-family: &quot;Open Sans&quot;, Arial, sans-serif; text-align: justify; background-color: transparent;\">&nbsp;</span><br></p>""";


  // Dummy product data
  static List<Product> dummyProducts = [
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


}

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