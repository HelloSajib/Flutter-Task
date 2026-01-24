import 'package:fluttertask/features/home/data/models/home_data_model.dart';

class HomeDataEntity {
  final List<HomepageCategory>? homepageCategories;
  final List<NewArrivalProduct>? newArrivalProducts;

  HomeDataEntity({
    this.homepageCategories,
    this.newArrivalProducts,
  });
}