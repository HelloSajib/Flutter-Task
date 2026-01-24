import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertask/core/utils/extensions/status_extension.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/ui_helpers/paddings.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/features/home/presentation/bloc/home_bloc.dart';
import 'package:fluttertask/features/home/presentation/widgets/sections/categories_sections.dart';
import 'package:fluttertask/features/home/presentation/widgets/sections/new_arrivals_section.dart';
import 'package:fluttertask/widgets/circle_loading.dart';
import 'package:fluttertask/widgets/error_widget.dart';
import 'package:fluttertask/widgets/text_forms/search_text_form_fields.dart';

class HomePage extends HookWidget {

  static const String path = "/home";
  static const String name = "home";

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();

    void onSearch() {}

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Container(
          width: 1.sw,
          height: 1.sh,
          padding: paddingTop16,
          child: BlocBuilder<HomeBloc, HomeState>(
            builder: (context, state) {

              if(state.status.isLoading){
                return CircleLoadingWidget();
              }else if(state.status.isSuccess){
                return ListView(
                  children: [
                    Padding(
                      padding: paddingH24,
                      child: SearchTextFormFields(
                        controller: controller,
                        onSearch: onSearch,
                      ),
                    ),
                    gap18,
                    CategoriesSections(),
                    Padding(
                      padding: paddingH24,
                      child: NewArrivalsSection(),
                    ),
                    gap12
                  ],
                );
              }else{
                return ApiErrorWidget(
                    errorMessage: state.message ?? "Something went wrong",
                    onRetry: (){}
                );
              }

            },
          ),
        ),
      ),
    );
  }
}
