import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertask/core/mock_data/mock_data.dart';
import 'package:fluttertask/core/utils/extensions/status_extension.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/ui_helpers/spacing.dart';
import 'package:fluttertask/features/product_details/presentation/bloc/product_details_bloc.dart';
import 'package:fluttertask/features/product_details/presentation/bloc/product_details_event.dart';
import 'package:fluttertask/features/product_details/presentation/widgets/sections/add_to_cart_section.dart';
import 'package:fluttertask/features/product_details/presentation/widgets/sections/product_image_section.dart';
import 'package:fluttertask/features/product_details/presentation/widgets/sections/product_info_section.dart';
import 'package:fluttertask/widgets/circle_loading.dart';
import 'package:fluttertask/widgets/error_widget.dart';

class ProductDetailsPage extends HookWidget {

  static const String path = "/product-details";
  static const String name = "product-details";

  final String slug;

  const ProductDetailsPage({
    super.key, required this.slug
  });

  @override
  Widget build(BuildContext context) {
    void getProductDetails() {
      context.read<ProductDetailsBloc>().add(GetProductDetails(slug: slug));
    }

    useEffect(() {
      Future.microtask(() => getProductDetails());
      return null;
    }, []);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SizedBox(
        width: 1.sw,
        height: 1.sh,
        child: BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
          builder: (context, state) {

           if(state.status.isLoading){
             return const CircleLoadingWidget();
           }else if(state.status.isSuccess){

             final productDetails = state.productDetailsEntity?.product;

             return Column(
               children: [


                 Expanded(
                   child: SingleChildScrollView(
                     child: Column(
                       children: [
                         ProductImageSection(
                           //thumbImage: productDetails?.thumbImage ?? "",
                           thumbImage: "https://static.vecteezy.com/system/resources/thumbnails/056/102/431/small/futuristic-headphones-with-blue-neon-lights-isolated-on-transparent-background-free-png.png",
                           variantsImages: List<String>.from(productDetails?.activeVariants ?? []),
                         ),
                         gap24,
                         ProductInfoSection(
                           price: (productDetails?.offerPrice ?? 0).toDouble(),
                           regularPrice: (productDetails?.price ?? 0).toDouble(),
                           category: productDetails?.category?.name ?? "N/A",
                           name: productDetails?.name ?? "N/A",
                           rating: double.parse(productDetails?.averageRating ?? "0.0"),
                           reviewCount: productDetails?.avgReview?.length ?? 0,
                           description: productDetails?.longDescription ?? "N/A",
                         ),
                       ],
                     ),
                   ),
                 ),

                 const AddToCartSection()

               ],
             );
           }else{
             return ApiErrorWidget(
               errorMessage: state.message ?? "Something went wrong",
               onRetry: getProductDetails,
             );
           }

          },
        ),
      ),
    );
  }
}
