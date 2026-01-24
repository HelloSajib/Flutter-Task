import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/utils/enums/enums.dart';
import 'package:fluttertask/features/home/data/models/home_data_model.dart';
import 'package:fluttertask/features/home/domain/entities/home_data_entity.dart';
import 'package:fluttertask/features/home/domain/usecases/get_home_data_usecase.dart';
import 'package:fluttertask/features/home/presentation/bloc/home_event.dart';
import 'package:fluttertask/features/products/domain/entities/products_entity.dart';
import 'package:fluttertask/features/products/domain/usecases/get_products_usecase.dart';
import 'package:fluttertask/features/products/presentation/bloc/products_event.dart';
import 'package:fluttertask/features/products/data/models/products_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent,HomeState> {

  HomeBloc() :super(HomeState.initial()) {
    on<GetHomeData>(_onGetHomeData);
  }


  Future<void> _onGetHomeData(GetHomeData event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: Status.loading));
    var result = await sl<GetHomeDataUseCase>().call();
    result.fold(
            (error) => emit(state.copyWith(status: Status.error, message: error.message)),
            (data) => emit(state.copyWith(
                status: Status.success,
                homeDataEntity: data,
                homepageCategories: data.homepageCategories,
                newArrivalProducts: data.newArrivalProducts
            ))
    );
  }




}