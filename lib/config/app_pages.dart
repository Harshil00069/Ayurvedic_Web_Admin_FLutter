import 'package:adminweb/screens/dashboard_screen.dart';
import 'package:adminweb/screens/module/product/screen/add_new_product_screen.dart';
import 'package:adminweb/screens/authentication/Login/screen/login_screen.dart';
import 'package:adminweb/screens/module/product/screen/product_list_screen.dart';
import 'package:adminweb/screens/module/user/screen/user_list_screen.dart';
import 'package:get/get.dart';

abstract class AppRoutes {
  static const loginScreen = '/login-screen';
  static const dashboardScreen = '/dashboard-screen';
  static const addNewProductScreen = '/add-new-product-screen';
  static const productListScreen = '/Product-List-Screen';
  static const userListScreen = '/User-List-Screen';
}

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.loginScreen, page: () => LoginScreen(),transition: Transition.fadeIn,  transitionDuration: Duration(milliseconds: 400),),
    GetPage(name: AppRoutes.dashboardScreen, page: () => DashboardScreen(),transition: Transition.fadeIn,  transitionDuration: Duration(milliseconds: 400),),
    GetPage(name: AppRoutes.addNewProductScreen, page: () => AddNewProductScreen(),transition: Transition.fadeIn,  transitionDuration: Duration(milliseconds: 400),),
    GetPage(name: AppRoutes.productListScreen, page: () => ProductListScreen(),transition: Transition.fadeIn,  transitionDuration: Duration(milliseconds: 400),),
    GetPage(name: AppRoutes.userListScreen, page: () => UserListScreen(),transition: Transition.fadeIn,  transitionDuration: Duration(milliseconds: 400),),
  ];
}