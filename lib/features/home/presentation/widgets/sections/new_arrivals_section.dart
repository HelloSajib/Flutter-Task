import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:fluttertask/core/constants/api_urls.dart';
import 'package:fluttertask/core/mock_data/mock_data.dart';
import 'package:fluttertask/core/utils/extensions/null_empty_extension.dart';
import 'package:fluttertask/core/utils/ui_helpers/margins.dart';
import 'package:fluttertask/features/home/data/models/home_data_model.dart';
import 'package:fluttertask/features/home/presentation/bloc/home_bloc.dart';
import 'package:fluttertask/features/home/presentation/widgets/section_header.dart';
import 'package:fluttertask/features/product_details/presentation/pages/product_details_page.dart';
import 'package:fluttertask/features/products/presentation/pages/products_page.dart';
import 'package:fluttertask/widgets/empty_widget.dart';
import 'package:fluttertask/widgets/item_view/product_item_view.dart';
import 'package:go_router/go_router.dart';


class NewArrivalsSection extends HookWidget {
  const NewArrivalsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        SectionHeader(
          title: "New Arrivals",
          onActionTap: () => context.push(ProductsPage.path),
        ),

        BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {

            if(state.newArrivalProducts.isNotNullAndNotEmpty){
              return MasonryGridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.w,
                itemCount: state.newArrivalProducts?.length,
                itemBuilder: (context, index) {

                  NewArrivalProduct product = state.newArrivalProducts![index];

                  return InkWell(
                    onTap: () {
                      Map<String, dynamic> queryParameters = {
                        "slug": product.slug,
                      };
                      context.pushNamed(
                          ProductDetailsPage.name,
                          queryParameters: queryParameters
                      );
                    },
                    child: ProductItemView(
                      margin: margin0,
                      imageUrl: ApiUrls.imageBaseURL + (product.thumbImage ?? ""),
                      price: product.offerPrice ?? 0,
                      regularPrice: product.price ?? 0,
                      productTitle: product.name ?? "N/A",
                      productRating: double.parse(product.averageRating ?? "0"),
                    ),
                  );
                },
              );

            }else{
              return EmptyWidget(
                  title: "No New Arrivals Found",
                  description: "Please try again later"
              );
            }


          },
        ),
      ],
    );
  }
}
