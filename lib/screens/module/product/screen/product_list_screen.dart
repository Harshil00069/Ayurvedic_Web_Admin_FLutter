import 'package:adminweb/common_controller/custom_controller.dart';
import 'package:adminweb/config/app_colors.dart';
import 'package:adminweb/config/app_pages.dart';
import 'package:adminweb/custom_widget/common_header.dart';
import 'package:adminweb/custom_widget/custom_drawer.dart';
import 'package:adminweb/screens/module/product/controller/product_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ProductController controller = Get.put(ProductController());
  double kTabletBreakpoint = 950.0;
  final CommonController commonCtrl = Get.find<CommonController>();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double effectiveWidth = constraints.maxWidth < kTabletBreakpoint
            ? kTabletBreakpoint
            : constraints.maxWidth;
        final bool isDesktop = constraints.maxWidth > kTabletBreakpoint;
        // print("check condition=> ${constraints.maxWidth > kTabletBreakpoint} ${constraints.maxWidth}> ${kTabletBreakpoint}");
        return Scaffold(
          backgroundColor: Colors.white,
          // --- Core Layout Logic --
          body: Builder(
            builder: (context) {
              return isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomDrawer(isDesktop: false),
                        Expanded(
                          child: _buildDashboardContent(
                            isDesktop: isDesktop,
                            context: context,
                            effectiveWidth: effectiveWidth,
                            effectiveHeight: constraints.maxHeight,
                          ),
                        ),
                      ],
                    )
                  // Main Content Area for Mobile/Tablet (uses the full width)
                  : _buildDashboardContent(
                      isDesktop: isDesktop,
                      context: context,
                      effectiveWidth: effectiveWidth,
                      effectiveHeight: constraints.maxHeight,
                    );
            },
          ),

          // Drawer for Mobile/Tablet
          drawer: isDesktop
              ? null
              : Drawer(child: CustomDrawer(isDesktop: true)),
        );
      },
    );
  }

  // --- Dashboard Content Builder ---
  Widget _buildDashboardContent({
    required bool isDesktop,
    required BuildContext context,
    required double effectiveWidth,
    required double effectiveHeight,
  }) {
    return SingleChildScrollView(
      physics: NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CommonHeader(isDesktop: isDesktop, context: context),
          /*Row(
            mainAxisAlignment: !isDesktop
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.end,
            children: [
              if (!isDesktop)
                IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                ),
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                        'Hey ${UserInfo.loginUserModel.value.username}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(UserInfo.loginUserModel.value.email,
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),*/
          Container(
            color: AppColor.secondary,
            height: Get.height,
            width: Get.width,
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Products',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            commonCtrl.selectedRoute.value =
                                AppRoutes.addNewProductScreen;

                            await Get.toNamed(AppRoutes.addNewProductScreen,arguments: {"isUpdate":false,"index":0});
                            String currentPageName = Get.currentRoute;
                            commonCtrl.selectedRoute.value = currentPageName;
                          },
                          style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 18),
                              backgroundColor: AppColor.drawerSelectedColor),
                          child: Text("Add New Product", style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColor.white,
                          ),),
                        ),

                       /* GestureDetector(
                          onTap: () async {
                            commonCtrl.selectedRoute.value =
                                AppRoutes.addNewProductScreen;
                            // await Get.toNamed(AppRoutes.addNewProductScreen,arguments: false);
                            await Get.toNamed(AppRoutes.addNewProductScreen,arguments: {"isUpdate":false,"index":0});
                            String currentPageName = Get.currentRoute;
                            commonCtrl.selectedRoute.value = currentPageName;
                          },
                          child: Container(
                            padding: EdgeInsets.all(12),
                            margin: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColor.drawerSelectedColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              "Add New Product",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColor.white,
                              ),
                            ),
                          ),
                        ),*/
                      ],
                    ),

                    const SizedBox(height: 20),
                    // 2. Metric Cards Grid
                    _buildProductList(width: effectiveWidth, isWeb: isDesktop),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductList({required double width, required bool isWeb}) {
    return Obx(
      () => controller.isProductListLoading.value
          ? CircularProgressIndicator()
          : Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                padding: EdgeInsets.all(16),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: width,
                    height: controller.productList.length > 10
                        ? Get.height * 0.68
                        : null,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: DataTable(
                        columns: [
                          DataColumn(
                            label: Text("Product"),
                            columnWidth: isWeb
                                ? FixedColumnWidth(40)
                                : FixedColumnWidth(140),
                          ),
                          DataColumn(
                            label: Text("Price"),
                            columnWidth: isWeb
                                ? FixedColumnWidth(0)
                                : FixedColumnWidth(100),
                          ),
                          DataColumn(
                            label: Text("Stock"),
                            columnWidth: isWeb
                                ? FixedColumnWidth(0)
                                : FixedColumnWidth(100),
                          ),
                          DataColumn(
                            label: Text("Visibility"),
                            columnWidth: isWeb
                                ? FixedColumnWidth(0)
                                : FixedColumnWidth(130),
                          ),
                          DataColumn(
                            label: Text("Featured"),
                            columnWidth: isWeb
                                ? FixedColumnWidth(0)
                                : FixedColumnWidth(130),
                          ),
                          DataColumn(
                            label: Text("Date"),
                            columnWidth: isWeb
                                ? FixedColumnWidth(80)
                                : FixedColumnWidth(120),
                          ),
                          DataColumn(
                            label: Text("Action"),
                            columnWidth: isWeb
                                ? FixedColumnWidth(0)
                                : FixedColumnWidth(130),
                          ),
                        ],
                        rows: controller.productList.map((item) {
                          int index = controller.productList.indexOf(item);
                          return DataRow(
                            cells: [
                              DataCell(Text(item.productName)),
                              DataCell(Text(item.price.toString())),
                              DataCell(Text(item.stock.toString())),
                              DataCell(
                                _statusBox(
                                  item.productVisibility,
                                  item.productVisibility
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                              DataCell(
                                Visibility(
                                  visible:
                                      item.isProductVisibilityLoading.value,
                                  replacement: Container(
                                    width: 80,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(40),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                            alpha: 0.08,
                                          ),
                                          blurRadius: 10,
                                          spreadRadius: 1,
                                          offset: Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        IconButton(
                                          icon: Icon(
                                            Icons.check_circle_outline,
                                            color: item.productVisibility
                                                ? Colors.green
                                                : Colors.black54,
                                          ),
                                          onPressed: () {
                                            controller
                                                .updateProductVisibilityApi(
                                                  id: item.id,
                                                  status: true,
                                                  position: controller
                                                      .productList
                                                      .indexOf(item),
                                                );
                                          },
                                        ),
                                        IconButton(
                                          icon: Icon(
                                            Icons.cancel_outlined,
                                            color: item.productVisibility
                                                ? Colors.black54
                                                : Colors.red,
                                          ),
                                          onPressed: () {
                                            controller
                                                .updateProductVisibilityApi(
                                                  id: item.id,
                                                  status: false,
                                                  position: controller
                                                      .productList
                                                      .indexOf(item),
                                                );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                  child: Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(40),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(
                                            alpha: 0.08,
                                          ),
                                          blurRadius: 10,
                                          spreadRadius: 1,
                                          offset: Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    height: 36,
                                    width: 36,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 3,
                                    ),
                                  ),
                                ),
                              ),
                              DataCell(Text(formatDateTime(item.createdAt.toString()))),
                              DataCell(
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.edit,
                                        color: Colors.blueAccent,
                                      ),
                                      onPressed: () async {
                                        await Get.toNamed(AppRoutes.addNewProductScreen,arguments: {"isUpdate":true,"index":index});
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                      ),
                                      onPressed: () {
                                        showDeleteConfirmation(context, item.productName,index,);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                        headingRowHeight: 50,
                        dataRowMinHeight: 40,
                        dataRowMaxHeight: 70,
                        dividerThickness: 0,
                        headingRowColor: WidgetStateProperty.all(
                          AppColor.secondary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }

  void showDeleteConfirmation(BuildContext context, String productName,int position) {
    Get.dialog(barrierDismissible: false,
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          width: 400, // Fixed width looks better on Web
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.delete_forever, color: Colors.red, size: 60),
              const SizedBox(height: 15),
              const Text(
                "Confirm Delete",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                "Are you sure you want to delete '$productName'? This action cannot be undone.",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  // Cancel Button
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        side: const BorderSide(color: Colors.grey),
                      ),
                      child: const Text("Cancel", style: TextStyle(color: Colors.black)),
                    ),
                  ),
                  const SizedBox(width: 15),
                  // Delete Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        controller.deleteProductApi(productId: controller.productList[position].id, position: position);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      child:  Obx(() => controller.isDeleteLoading.value ? SizedBox(height: 20,width: 20,child: const CircularProgressIndicator(color: Colors.white,)) : const Text("Delete", style: TextStyle(color: Colors.white))),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  String formatDateTime(String dateString) {
    DateTime dateTime = DateTime.parse(dateString);
    String formattedDate = DateFormat('dd/MM/yyyy').format(dateTime);
    return formattedDate;
  }

  Widget _statusBox(bool status, Color color) {
    String visibility = status ? "Publish" : "UnPublish";
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        visibility,
        style: TextStyle(
          fontSize: 12,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget customTag({required String text, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}

