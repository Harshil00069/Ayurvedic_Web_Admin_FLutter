import 'dart:convert';
import 'dart:io';
import 'package:adminweb/config/app_colors.dart';
import 'package:adminweb/custom_widget/common_header.dart';
import 'package:adminweb/custom_widget/custom_drawer.dart';
import 'package:adminweb/screens/module/product/controller/product_controller.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddNewProductScreen extends StatefulWidget {
  final bool isUpdateProductDetail = Get.arguments['isUpdate'] ?? false;
  final int index = Get.arguments['index'] ?? 0;
   AddNewProductScreen({super.key,});

  @override
  State<AddNewProductScreen> createState() => _AddNewProductScreenState();
}

class _AddNewProductScreenState extends State<AddNewProductScreen> {
  final ProductController productController = Get.put(ProductController());
  double kTabletBreakpoint = 1200.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      productController.clearData();
      if(widget.isUpdateProductDetail){
      var productDetail = productController.productList[widget.index];
      productController.productNameController.text = productDetail.productName;
      productController.productPriceController.text = productDetail.price.toString();
      productController.stockCountController.text = productDetail.stock.toString();
      productController.discountPriceController.text = productDetail.discountPrice.toString();
      productController.selectedOption.value = productDetail.productVisibility?1:2;
      productController.setMAinProductImage(productDetail.mainImage);
      productController.setSubImage(productDetail.subImages);
      productController.noteController.document = Document.fromJson(jsonDecode(productDetail.productDescription));
      }

    });

  }
  @override
  Widget build(BuildContext context) {
   return LayoutBuilder(
      builder: (context, constraints) {
        // print("Width=> ${constraints.maxWidth}");
        final bool isDesktop = constraints.maxWidth > kTabletBreakpoint;
        // print("check condition=> ${constraints.maxWidth > kTabletBreakpoint} ${constraints.maxWidth}> ${kTabletBreakpoint}");
        return Scaffold(
          backgroundColor: Colors.white,
          // --- Core Layout Logic --
          body: Builder(builder: (context) {
            return  isDesktop
                ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomDrawer(isDesktop: false,),
                Expanded(
                  child: _buildComonnDetailContent(
                    isDesktop: isDesktop,
                    context: context,
                  ),
                ),
              ],
            )
            // Main Content Area for Mobile/Tablet (uses the full width)
                : _buildComonnDetailContent(isDesktop: isDesktop, context: context);
          },),

          // Drawer for Mobile/Tablet
          drawer: isDesktop
              ? null
              : Drawer(child:  CustomDrawer(isDesktop: true,),),
        );
      },
    );
  }


  Widget _buildComonnDetailContent({
    required bool isDesktop,
    required BuildContext context,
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
                      const Text(
                        'Hey Support',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'support@codingwitht.com',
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
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(widget.isUpdateProductDetail? "Update Product" :"Add New Product",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    buildAddNewProductContent(isDesktop: isDesktop),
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

  Widget buildAddNewProductContent({
    required bool isDesktop,
}) {
    return Container(
      color: AppColor.secondary,
      height: Get.height,
      child: isDesktop ? SingleChildScrollView(
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex:isDesktop ?2:0,
                  child: Column(children: [
                    _buildAddNewProductCard(isDesktop: isDesktop),
                    const SizedBox(height: 20,),
                    _productPriceConfiguration(isDesktop: isDesktop),
                    const SizedBox(height: 20,),
                    _bottomBar(),
                  ],),
                ),
                SizedBox(width: 30,),
                Expanded(
                  child: Column(children: [
                    _productVisiblityCard(isDesktop: isDesktop),
                    SizedBox(height: 30,),
                    _productThumbnailCard(isDesktop: isDesktop),
                    SizedBox(height: 30,),
                    additionalImageList(),
                    SizedBox(height: 60,),

                  ],),
                ),
              ],
            ),
          ],
        ),
      ) :
      SingleChildScrollView(
        child: Column(
          children: [
            _buildAddNewProductCard(isDesktop: isDesktop),
            SizedBox(height: 30,),
            _productThumbnailCard(isDesktop: isDesktop),
            const SizedBox(height: 30,),
            additionalImageList(),
            SizedBox(height: 30,),
            _productPriceConfiguration(isDesktop: isDesktop),
            SizedBox(height: 30,),
            _productVisiblityCard(isDesktop: isDesktop),
            SizedBox(height: 30,),
            _bottomBar(),
            SizedBox(height: 60,),
          ],
        ),
      ),
    );
  }

  Widget _buildAddNewProductCard({required bool isDesktop,}) {
    final Color color = Colors.blue;
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.event_note_outlined,
                      color: color,
                      size: 20,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Basic Information",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.clip,
                    ),
                  ),
                ],
              ),
            ),
            TextFormField(controller: productController.productNameController,
              decoration: InputDecoration(
                labelText: "Product Name",
                labelStyle: TextStyle(color: Colors.black),
                prefixIcon: Icon(Icons.text_fields, color: AppColor.black),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  // Rounded corners for input fields
                  borderSide: BorderSide
                      .none, // Hide default border if using filled: true
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: const BorderSide(
                    color: Color(0xFF4267B2),
                    width: 2.0,
                  ),
                ),
                // To mimic the screenshot's light background on the input fields
                fillColor: Colors.grey.shade200,
                filled: true,
              ),
              // Add validator and save logic here
            ),
            QuillSimpleToolbar(
              controller: productController.noteController,
              config: const QuillSimpleToolbarConfig(showFontFamily: false),
            ),
            // Optional space between the toolbar and editor
            const SizedBox(width: 8),
            // B. QUILL EDITOR (Expanded to take 2 parts of the width)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8)),
                border: Border.all(color: Colors.grey),
              ),
              constraints: const BoxConstraints(minHeight: 350,),
              child: QuillEditor.basic(
                controller: productController.noteController,
                config: const QuillEditorConfig(padding: EdgeInsets.all(8.0)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _productVisiblityCard({required bool isDesktop}) {
    final Color color = Colors.blue;
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        padding: EdgeInsets.all(16),
        // width: isMobile ? Get.width : Get.width * 0.2,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.event_note_outlined,
                      color: color,
                      size: 20,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Product Visibility",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.clip,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Obx(
                  () => RadioGroup(
                    groupValue: productController.selectedOption.value,
                    onChanged: (value) =>
                        productController.selectedOption.value = value!,
                    child: Radio<int>(value: 1),
                  ),
                ),
                const Text('Publish'),
              ],
            ),
            Row(
              children: [
                Obx(
                  () => RadioGroup(
                    groupValue: productController.selectedOption.value,
                    onChanged: (value) =>
                        productController.selectedOption.value = value!,
                    child: Radio<int>(value: 2),
                  ),
                ),
                const Text('Draft'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _productThumbnailCard({required bool isDesktop}){
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          border: Border.all(color: Colors.grey.shade300), // Added a subtle border
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.purple.withValues(alpha: 0.1), // Example color
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.image_outlined, // Changed to image icon
                      color: Colors.purple, // Example color
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      "Product Thumbnail",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.clip,
                    ),
                  ),
                ],
              ),
            ),
            // Image display area
            Obx(()=> Center(
              child: Container(
                height: isDesktop ? Get.height*0.24: Get.width*0.3,
                width: isDesktop ? Get.width*0.3 : Get.width,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade400, width: 1),
                ),
                child: productController.pickedImage.value != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: kIsWeb ?Image.network(
                    productController.pickedImage.value!.path,
                    fit: BoxFit.cover,
                  ) : Image.file(
                    File(productController.pickedImage.value!.path),
                    fit: BoxFit.cover, // Ensures the image covers the container
                  ),
                )
                    : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.photo_outlined, color: Colors.grey.shade600),
                    const SizedBox(height: 8),
                    Text(
                      'No image selected',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            )),
            const SizedBox(height: 30),
            // "Add Thumbnail" button
            Center(
              child: ElevatedButton.icon(
                onPressed: (){
                  productController.pickImage(ImageSource.gallery);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4267B2), // Match your theme's blue
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.add_photo_alternate_outlined),
                label: const Text(
                  "Add Thumbnail",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _productPriceConfiguration({required bool isDesktop}){
    final Color color = Colors.blue;
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          border: Border.all(color: Colors.grey.shade300), // Added a subtle border
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      Icons.event_note_outlined,
                      color: color,
                      size: 20,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Product Price Configuration",
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.clip,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            isDesktop? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              SizedBox(width: Get.width*0.16,
                child: TextFormField(controller: productController.stockCountController,
                  decoration: InputDecoration(
                    labelText: "Stock",
                    labelStyle: TextStyle(color: Colors.black),
                    prefixIcon: Icon(Icons.production_quantity_limits, color: AppColor.black),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      // Rounded corners for input fields
                      borderSide: BorderSide
                          .none, // Hide default border if using filled: true
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(
                        color: Color(0xFF4267B2),
                        width: 2.0,
                      ),
                    ),
                    // To mimic the screenshot's light background on the input fields
                    fillColor: Colors.grey.shade200,
                    filled: true,
                  ),
                ),
              ),
              SizedBox(width: Get.width*0.16,
                child: TextFormField(controller: productController.productPriceController,
                  decoration: InputDecoration(
                    labelText: "Price",
                    labelStyle: TextStyle(color: Colors.black),
                    prefixIcon: Icon(Icons.currency_rupee, color: AppColor.black),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      // Rounded corners for input fields
                      borderSide: BorderSide
                          .none, // Hide default border if using filled: true
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(
                        color: Color(0xFF4267B2),
                        width: 2.0,
                      ),
                    ),
                    // To mimic the screenshot's light background on the input fields
                    fillColor: Colors.grey.shade200,
                    filled: true,
                  ),
                ),
              ),
              SizedBox(width: Get.width*0.16,
                child: TextFormField(controller: productController.discountPriceController,
                  decoration: InputDecoration(
                    labelText: "Discount Price",
                    labelStyle: TextStyle(color: Colors.black),
                    prefixIcon: Icon(Icons.discount, color: AppColor.black),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      // Rounded corners for input fields
                      borderSide: BorderSide
                          .none, // Hide default border if using filled: true
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(
                        color: Color(0xFF4267B2),
                        width: 2.0,
                      ),
                    ),
                    // To mimic the screenshot's light background on the input fields
                    fillColor: Colors.grey.shade200,
                    filled: true,
                  ),
                ),
              ),
            ],) : Column(children: [
              SizedBox(
                child: TextFormField(controller: productController.stockCountController,
                  decoration: InputDecoration(
                    labelText: "Stock",
                    labelStyle: TextStyle(color: Colors.black),
                    prefixIcon: Icon(Icons.production_quantity_limits, color: AppColor.black),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      // Rounded corners for input fields
                      borderSide: BorderSide
                          .none, // Hide default border if using filled: true
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(
                        color: Color(0xFF4267B2),
                        width: 2.0,
                      ),
                    ),
                    // To mimic the screenshot's light background on the input fields
                    fillColor: Colors.grey.shade200,
                    filled: true,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 10,bottom: 10),
                child: SizedBox(
                  child: TextFormField(controller: productController.productPriceController,
                    decoration: InputDecoration(
                      labelText: "Price",
                      labelStyle: TextStyle(color: Colors.black),
                      prefixIcon: Icon(Icons.currency_rupee, color: AppColor.black),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        // Rounded corners for input fields
                        borderSide: BorderSide
                            .none, // Hide default border if using filled: true
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: const BorderSide(
                          color: Color(0xFF4267B2),
                          width: 2.0,
                        ),
                      ),
                      // To mimic the screenshot's light background on the input fields
                      fillColor: Colors.grey.shade200,
                      filled: true,
                    ),
                  ),
                ),
              ),
              SizedBox(
                child: TextFormField(controller: productController.discountPriceController,
                  decoration: InputDecoration(
                    labelText: "Discount Price",
                    labelStyle: TextStyle(color: Colors.black),
                    prefixIcon: Icon(Icons.discount, color: AppColor.black),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      // Rounded corners for input fields
                      borderSide: BorderSide
                          .none, // Hide default border if using filled: true
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(color: Colors.grey, width: 0.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(
                        color: Color(0xFF4267B2),
                        width: 2.0,
                      ),
                    ),
                    // To mimic the screenshot's light background on the input fields
                    fillColor: Colors.grey.shade200,
                    filled: true,
                  ),
                ),
              ),
            ],)

            // Add your price configuration widgets here
          ],
        ),
      ),
    );
  }


  Widget additionalImageList(){
    return Card(
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          border: Border.all(color: Colors.grey.shade300), // Added a subtle border
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🖼️ Additional Images',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Obx listens to changes in controller.selectedImages list
            Obx(() {
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(), // Important for nested lists
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 columns for images
                  crossAxisSpacing: 8.0,
                  mainAxisSpacing: 8.0,
                  childAspectRatio: 1.3, // Square cells
                ),
                itemCount: productController.selectedImages.length + 1, // +1 for the Add button
                itemBuilder: (context, index) {
                  // The last item is always the Add button
                  if (index == productController.selectedImages.length) {
                    return _buildAddImageButton();
                  }

                  // Build the image preview with a delete button
                  return _buildImagePreview(productController.selectedImages[index], index);
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _bottomBar(){
    return Row(
      children: [
        GestureDetector(
          onTap: (){
            productController.clearData();
            Navigator.pop(context);
          },
          child: Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColor.white,
              border: Border.all(color: AppColor.drawerSelectedColor),
              borderRadius: BorderRadius.circular(8),

            ),
            child: Text(
              "Discard",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: AppColor.black),
            ),
          ),
        ),
      GestureDetector(
      onTap: (){
        if(widget.isUpdateProductDetail){
          productController.updateProductDetailsApi(id: productController.productList[widget.index].id);
        }else{
          productController.insertProductDetailsApi();
        }
      },
      child: Container(
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColor.drawerSelectedColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Obx(()=> productController.isDetailUpdateLoading.value ? Center(child: CircularProgressIndicator(color: Colors.white,),) :
    widget.isUpdateProductDetail? Text(
          "Update Changes",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: AppColor.white),
        ):
        Text(
          "Save Changes",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: AppColor.white),
        ), ),
      ),
    ),
    ],);
  }

  /// Widget for the Add Image button
  Widget _buildAddImageButton() {
    return GestureDetector(
      onTap: productController.pickImages,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: Colors.grey.shade300, width: 2),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_a_photo, size: 30, color: Colors.grey),
              SizedBox(height: 4),
              Text('Add Image', style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }

  /// Widget for displaying the selected image and its delete button
  Widget _buildImagePreview(XFile imageFile, int index) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // 1. Image Display
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child:FutureBuilder<Uint8List>(
            future: imageFile.readAsBytes(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return Image.memory(
                  snapshot.data!,
                  fit: BoxFit.cover,
                );
              }
              return Container(color: Colors.grey[300]);
            },
          )

          // kIsWeb ?Image.memory(imageFile.,
          //   fit: BoxFit.cover,
          // ) : Image.memory(imageFile.bytes!,
          //   fit: BoxFit.cover, // Ensures the image covers the container
          // ),
        ),

        // 2. Delete Button (Positioned at the top right)
        Positioned(
          top: 0,
          right: 0,
          child: GestureDetector(
            onTap: () => productController.removeImage(index),
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.close,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
