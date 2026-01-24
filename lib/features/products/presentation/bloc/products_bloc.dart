import 'dart:math';

import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/utils/enums/enums.dart';
import 'package:fluttertask/features/products/data/models/category_products_model.dart';
import 'package:fluttertask/features/products/domain/entities/category_products_entity.dart';
import 'package:fluttertask/features/products/domain/entities/products_entity.dart';
import 'package:fluttertask/features/products/domain/usecases/get_category_products_usecase.dart';
import 'package:fluttertask/features/products/domain/usecases/get_products_usecase.dart';
import 'package:fluttertask/features/products/presentation/bloc/products_event.dart';
import 'package:fluttertask/features/products/data/models/products_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent,ProductsState> {

  ProductsBloc() :super(ProductsState.initial()) {
    on<GetProducts>(_onGetProducts);
    on<GetCategoryProducts>(_onGetCategoryProducts);
  }


  Future<void> _onGetProducts(GetProducts event, Emitter<ProductsState> emit) async {
    emit(state.copyWith(status: Status.loading));
    var result = await sl<GetProductsUseCase>().call();
    result.fold(
            (error) => emit(state.copyWith(status: Status.error, message: error.message)),
            (data) => emit(state.copyWith(
                status: Status.success,
                productsEntity: data,
                products: data.productsData?.products
            ))
    );
  }


  Future<void> _onGetCategoryProducts(GetCategoryProducts event, Emitter<ProductsState> emit) async {
    emit(state.copyWith(status: Status.loading));
    var result = await sl<GetCategoryProductsUseCase>().call(params: event.categoryId);
    result.fold(
            (error) => emit(state.copyWith(status: Status.error, message: error.message)),
            (data) => emit(state.copyWith(
                status: Status.success,
                categoryProductsEntity: data,
                categoryProducts: data.categoryProducts
            ))
    );
  }


}