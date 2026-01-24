
part of 'home_bloc.dart';


class HomeState extends Equatable {
  final String? message;
  final Status status;
  final Status paginationStatus;
  final List<HomepageCategory>? homepageCategories;
  final List<NewArrivalProduct>? newArrivalProducts;
  final HomeDataEntity? homeDataEntity;

  const HomeState({
    required this.message,
    required this.status,
    required this.paginationStatus,
    required this.homepageCategories,
    required this.newArrivalProducts,
    required this.homeDataEntity,
  });

  /// Initial state factory
  factory HomeState.initial() => const HomeState(
    message: null,
    status: Status.initial,
    paginationStatus: Status.initial,
    homeDataEntity: null,
    newArrivalProducts: null,
    homepageCategories: null
  );

  /// Copy with new values
  HomeState copyWith({
    String? message,
    Status? status,
    Status? paginationStatus,
    List<HomepageCategory>? homepageCategories,
    List<NewArrivalProduct>? newArrivalProducts,
    HomeDataEntity? homeDataEntity,
  }) {
    return HomeState(
      message: message ?? this.message,
      status: status ?? this.status,
      paginationStatus: paginationStatus ?? this.paginationStatus,
      homepageCategories: homepageCategories ?? this.homepageCategories,
      newArrivalProducts: newArrivalProducts ?? this.newArrivalProducts,
      homeDataEntity: homeDataEntity ?? this.homeDataEntity,
    );
  }

  /// Equatable props — always last
  @override
  List<Object?> get props => [
    message,
    status,
    newArrivalProducts,
    homepageCategories,
    paginationStatus,
    homeDataEntity
  ];

}


