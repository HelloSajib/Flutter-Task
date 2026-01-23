import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/core/utils/styles/app_colors.dart';
import 'package:fluttertask/core/utils/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertask/features/home/presentation/pages/home_page.dart';
import 'package:go_router/go_router.dart';

class BottomNavigationPage extends HookWidget {

  final Widget child;
  const BottomNavigationPage({
    super.key,
    required this.child
  });

  @override
  Widget build(BuildContext context) {
    final currentIndex = useState<int>(0);

    void onTap(int index){
      currentIndex.value = index;
      switch (index) {
        case 0:
          context.go(HomePage.path);
        case 1:
          context.go(HomePage.path);
        case 2:
          context.go(HomePage.path);
        case 3:
          context.go(HomePage.path);

      }

    }


    void initialIndex() {
      final location = GoRouter.of(context).state.path;
      if (location == HomePage.path) {
        currentIndex.value = 0;
      } else if (location == HomePage.path) {
        currentIndex.value = 1;
      } else if (location == HomePage.path) {
        currentIndex.value = 2;
      } else if (location == HomePage.path) {
        currentIndex.value = 3;
      }
    }


    useEffect((){
      initialIndex();
      return null;
    },[]);


    return Scaffold(
      backgroundColor: AppColors.background,
      body: child,
      bottomNavigationBar: Container(
        height: 75.h,
        decoration: BoxDecoration(
            boxShadow: [
            BoxShadow(
              color: Color(0x26000000),
              blurRadius: 20,
              offset: Offset(0, -2),
              spreadRadius: 4,
            )
          ]
        ),
        child: ClipRRect(
          borderRadius: .vertical(
              top: .circular(20.r)
          ),
          child: BottomNavigationBar(
            currentIndex: currentIndex.value,
            backgroundColor: Colors.white,
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            elevation: 100,
            selectedLabelStyle: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.bold,
            ),
            unselectedLabelStyle: AppTextStyles.bodySmall.copyWith(
              fontWeight: FontWeight.bold,
            ),
            selectedItemColor: AppColors.primaryColor,
            onTap: onTap,
            items: [
              BottomNavigationBarItem(
                label: "Home",
                backgroundColor: Colors.white,
                icon: SvgPicture.asset(
                  "assets/icons/home_icon.svg",
                ),
              ),
          
          
              BottomNavigationBarItem(
                label: "Message",
                icon: SvgPicture.asset(
                  "assets/icons/message_icon.svg",
                ),
              ),
          
          
              BottomNavigationBarItem(
                label: "Orders",
                icon: SvgPicture.asset(
                  "assets/icons/order_icon.svg",
                ),
              ),
          
          
              BottomNavigationBarItem(
                label: "Profile",
                icon: SvgPicture.asset(
                  "assets/icons/profile_icon.svg",
                  width: 30.w,
                  height: 30.w,
                ),
              ),
          
            ],
          ),
        ),
      ),
    );
  }
}
