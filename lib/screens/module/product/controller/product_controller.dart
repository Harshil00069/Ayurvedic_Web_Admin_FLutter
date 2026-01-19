import 'dart:convert';

import 'package:adminweb/api/dio_clients/api_implementor.dart';
import 'package:adminweb/api/dio_clients/dio_http_handler.dart';
import 'package:adminweb/config/config_toast.dart';
import 'package:adminweb/constant/common_utils.dart';
import 'package:adminweb/screens/module/product/model/product_data_model.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProductController extends GetxController {
  RxInt selectedOption = 1.obs;
  var selectedImages = <XFile>[].obs;
  RxList<ProductData> productList = <ProductData>[].obs;
  var pickedImage = Rxn<XFile>();
  final productNameController = TextEditingController();
  final productPriceController = TextEditingController();
  final stockCountController = TextEditingController();
  final discountPriceController = TextEditingController();
  final productDescriptionController = TextEditingController();
  RxBool isDetailUpdateLoading = false.obs;
  RxBool isProductListLoading = false.obs;
  RxBool isDeleteLoading = false.obs;
  final QuillController noteController = QuillController.basic();

  @override
  void onInit() {
    super.onInit();
    fetchProductDetailsApi();
  }

  // 3. Method to pick the image
  Future<void> pickImage(ImageSource source) async {
    final ImagePicker picker = ImagePicker();
    try {
      final XFile? selected = await picker.pickImage(
        source: source,
        imageQuality: 80, // Optional: compress image
      );

      if (selected != null) {
        pickedImage.value = selected;// Updates the UI
        update();
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  void setMAinProductImage(String imageUrl) {
    if(imageUrl.isNotEmpty){
      String fileName = imageUrl.split('/').last;
      pickedImage.value = XFile(imageUrl, name: fileName);
    }
  }

  void setSubImage(List<String> imageUrls) {
    if (imageUrls.isNotEmpty) {
      selectedImages.clear();

      // Map the URLs to XFiles while extracting the name
      var files = imageUrls.map((url) {
        String fileName = url.split('/').last; // Get 'image.png' from URL
        return XFile(url, name: fileName);
      }).toList();

      selectedImages.addAll(files);
      // // Debug print to verify
      // for (var file in selectedImages) {
      //   print("Sub-image name: ${file.name}");
      // }

      update();
    }
  }

  void clearData() {
    pickedImage.value = null;
    selectedImages.clear();
    productNameController.clear();
    productPriceController.clear();
    stockCountController.clear();
    discountPriceController.clear();
    update();
  }

  void pickImages() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(withData: true,
        type: FileType.image,
        allowMultiple: true, // Allow selecting multiple files
      );

      if (result != null) {
        // Add the new files to the reactive list
        selectedImages.addAll(result.xFiles);
      }
    } catch (e) {
      // print('Error picking images: $e');
      // Optionally show a Get.snackbar error
    }
  }

  /// Removes an image from the list by index.
  void removeImage(int index) {
    if (index >= 0 && index < selectedImages.length) {
      selectedImages.removeAt(index);
      // GetX automatically rebuilds the Obx widget wrapped around the list.
    }
  }

  List<String> columnsName = ['Product', 'Price', 'Stock', 'Status', 'Date', 'Action'];


  /// Insert Product Details
  Future<void> insertProductDetailsApi() async {
    String jsonNote = jsonEncode(noteController.document.toDelta().toJson());
    try {
      isDetailUpdateLoading.value = true;

      var response = await ApiImplementor.insertProductDetailApiImplementer(
        productImagePath: pickedImage.value!,
        productName: productNameController.text,
        productPrice: productPriceController.text,
        discountPrice: discountPriceController.text,
        stockCount: stockCountController.text,
        productDescription: jsonNote,
        subImagePaths: selectedImages.isNotEmpty ? selectedImages : <XFile>[],
        productVisibility: selectedOption.value == 1 ? true : false,
      );
      if (response.status == 1) {
        Get.back();
        ConfigToast.showToast( message: response.message, type: ToastType.success);
        fetchProductDetailsApi();
      }else{
        ConfigToast.showToast( message: response.message, type: ToastType.info);
      }
    } on DioException catch (e) {
      var error = DioExceptionHandler.handleDioError(e);
      ConfigToast.showToast( message: error, type: ToastType.error);
    } catch (e) {
      ConfigToast.showToast( message: e.toString(), type: ToastType.error);
    } finally {
      isDetailUpdateLoading.value = false;
    }
  }


  /// Update Product Details
  Future<void> updateProductDetailsApi({required String id}) async {
    String jsonNote = jsonEncode(noteController.document.toDelta().toJson());
    try {
      isDetailUpdateLoading.value = true;

      var response = await ApiImplementor.updateProductDetailApiImplementer(
        id: id,
        productImagePath: pickedImage.value!,
        productName: productNameController.text,
        productPrice: productPriceController.text,
        discountPrice: discountPriceController.text,
        stockCount: stockCountController.text,
        productDescription: jsonNote,
        subImagePaths: selectedImages.isNotEmpty ? selectedImages : <XFile>[],
        productVisibility: selectedOption.value == 1 ? true : false,
      );
      if (response.status == 1) {
        Get.back();
        ConfigToast.showToast( message: response.message, type: ToastType.success);
        fetchProductDetailsApi();
      }else{
        ConfigToast.showToast( message: response.message, type: ToastType.info);
      }
    } on DioException catch (e) {
      var error = DioExceptionHandler.handleDioError(e);
      ConfigToast.showToast( message: error, type: ToastType.error);
    } catch (e) {
      ConfigToast.showToast( message: e.toString(), type: ToastType.error);
    } finally {
      isDetailUpdateLoading.value = false;
    }
  }

/// Fetch Product Details
  Future<void> fetchProductDetailsApi() async{
    try{
      isProductListLoading.value = true;
      productList.clear();
      var response = await ApiImplementor.fetchProductDataApiImplementer();

      if(response.data.isNotEmpty){
        productList.addAll(response.data);
      }
    }
    catch(e){
      ConfigToast.showToast( message: e.toString(), type: ToastType.error);
    }finally {
      isProductListLoading.value = false;
    }
  }

  /// Delete Product
  Future<void>  deleteProductApi({required String productId,required int position}) async{
    try{
      isDeleteLoading.value = true;
      var response = await ApiImplementor.deleteProductApiImplementer(id: productId);
        if(response.status == 1){
          ConfigToast.showToast( message: response.message, type: ToastType.success);
          productList.removeAt(position);
          productList.refresh();

        }else{
          ConfigToast.showToast( message: response.message, type: ToastType.info);
        }
    }
    catch(e){
      ConfigToast.showToast( message: e.toString(), type: ToastType.error);
    }finally {
      isDeleteLoading.value = false;
      Get.back();
    }
  }


  Future<void> updateProductVisibilityApi({required String id, required bool status,required int position}) async{
    try{
      productList[position].isProductVisibilityLoading.value = true;
      var response = await ApiImplementor.updateProductVisibilityApiImplementer(id: id, status: status);
        if(response.status == 1){
          ConfigToast.showToast( message: response.message, type: ToastType.success);
          productList[position].productVisibility = status;
          productList.refresh();
        }else{
          ConfigToast.showToast( message: response.message, type: ToastType.info);
        }
    }
    catch(e){
      ConfigToast.showToast( message: e.toString(), type: ToastType.error);
    }finally {
      productList[position].isProductVisibilityLoading.value = false;
    }
  }


}