class ApiUrls {
  // Private constructor to prevent instantiation
  ApiUrls._();

  /// Development Base Url
  //static const String _baseURL = "http://13.232.166.226:3031";
  /// Staging Base Url
  //static const String _baseURL = "http://192.168.20.244:9090";
  /// Production Base Url
  static const String _baseURL = "https://mamunuiux.com/flutter_task";

  /// Image Base Url
  static const String _imageBaseURL = "https://mamunuiux-files.s3.ap-south-1.amazonaws.com/images/";

  /// Home Endpoints
  static const String home = "/api";

  /// Products Endpoints
  static const String products = "/api/product";
  static const String ctgProducts = "/api/product-by-category/";


  // Public getter to access the base URL
  static String get baseURL => _baseURL;
  static String get imageBaseURL => _imageBaseURL;


  // Pass without access token
  static List<String> basicAuthUrls = [];

}