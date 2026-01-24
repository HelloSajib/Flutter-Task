import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/utils/enums/enums.dart';
import 'package:fluttertask/features/product_details/domain/entities/product_details_entity.dart';
import 'package:fluttertask/features/product_details/domain/usecases/get_product_details_usecase.dart';
import 'package:fluttertask/features/product_details/presentation/bloc/product_details_event.dart';

part 'product_details_state.dart';

class ProductDetailsBloc extends Bloc<ProductDetailsEvent, ProductDetailsState>{

  ProductDetailsBloc():super(ProductDetailsState.initial()){
    on<GetProductDetails>(_onGetProductDetails);
  }


  Future<void> _onGetProductDetails(GetProductDetails event, Emitter<ProductDetailsState> emit) async {
    emit(state.copyWith(status: Status.loading));
    var result = await sl<GetProductDetailsUseCase>().call(params: event.productId);
    result.fold(
            (error) => emit(state.copyWith(status: Status.error, message: error.message)),
            (data) => emit(state.copyWith(
              status: Status.success,
              productDetailsEntity: data,
            ))
    );
  }

}