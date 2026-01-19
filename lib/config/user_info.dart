
import 'package:adminweb/api/api_urls.dart';
import 'package:adminweb/config/app_pages.dart';
import 'package:adminweb/screens/authentication/Login/model/admin_login_model.dart';
import 'package:adminweb/utils/app_prefs_manager.dart';
import 'package:get/get.dart';


class UserInfo{
  static Rx<AdminLoginModel> loginUserModel = AdminLoginModel().obs;

  static Future<void> setLoginUserDetailBucket({
    required AdminLoginModel userData,
  }) async {
    await SharedPref.save(ApiUrls.loginUser, userData.toJson());
    await SharedPref.setAccessToken(name: userData.jwtToken);
    await fillUserDetailBucket();
    Get.toNamed(AppRoutes.dashboardScreen);
  }

  static Future<void> fillUserDetailBucket() async {
    var tempData = await SharedPref.read(ApiUrls.loginUser);
    if (tempData != null) {
      loginUserModel.value = AdminLoginModel.fromJson(tempData);
    }
  }

}
