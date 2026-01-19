import 'package:get/get_rx/src/rx_types/rx_types.dart';

class ProductDataModel {
  ProductDataModel({
    required this.success,
    required this.count,
    required this.data,
  });

  final bool success;
  final int count;
  final List<ProductData> data;

  factory ProductDataModel.fromJson(Map<String, dynamic> json){
    return ProductDataModel(
      success: json["success"] ?? false,
      count: json["count"] ?? 0,
      data: json["data"] == null ? [] : List<ProductData>.from(json["data"]!.map((x) => ProductData.fromJson(x))),
    );
  }

}

class ProductData {
  ProductData({
    required this.id,
    required this.productDescription,
    required this.stock,
    required this.price,
    required this.discountPrice,
    required this.productVisibility,
    required this.mainImage,
    required this.subImages,
    required this.createdAt,
    required this.updatedAt,
    required this.productName,
    required this.isProductVisibilityLoading,
  });

  final String id;
  final String productDescription;
  final int stock;
  final int price;
  final int discountPrice;
  bool productVisibility;
  final String mainImage;
  final List<String> subImages;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String productName;
  RxBool isProductVisibilityLoading = false.obs;

  factory ProductData.fromJson(Map<String, dynamic> json){
    return ProductData(
      id: json["_id"] ?? "",
      productDescription: json["product_description"] ?? "",
      stock: json["stock"] ?? 0,
      price: json["price"] ?? 0,
      discountPrice: json["discount_price"] ?? 0,
      productVisibility: json["product_visibility"] ?? false,
      mainImage: json["mainImage"] ?? "",
      subImages: json["subImages"] == null ? [] : List<String>.from(json["subImages"]!.map((x) => x)),
      createdAt: DateTime.tryParse(json["createdAt"] ?? ""),
      updatedAt: DateTime.tryParse(json["updatedAt"] ?? ""),
      productName: json["product_name"] ?? "",
      isProductVisibilityLoading: false.obs,
    );
  }

}

/*
{
	"success": true,
	"count": 6,
	"data": [
		{
			"_id": "6964d561cd4edc66431a4965",
			"product_description": "",
			"stock": 25,
			"price": 250,
			"discount_price": 10,
			"product_visibility": true,
			"mainImage": "http://localhost:3000/uploads/1768215905257-scaled_16111.png",
			"subImages": [
				"http://localhost:3000/uploads/1768215905275-Gemini_Generated_Image_h7orioh7orioh7or.png",
				"http://localhost:3000/uploads/1768215905287-signature_pen.png"
			],
			"createdAt": "2026-01-12T11:05:05.309Z",
			"updatedAt": "2026-01-12T11:05:05.309Z"
		},
		{
			"_id": "6964d5b1cd4edc66431a4968",
			"product_name": "demo",
			"product_description": "demo detail",
			"stock": 10,
			"price": 250,
			"discount_price": null,
			"product_visibility": false,
			"mainImage": "http://localhost:3000/uploads/1768215985904-signature.jpg",
			"subImages": [],
			"createdAt": "2026-01-12T11:06:25.908Z",
			"updatedAt": "2026-01-12T11:06:25.908Z"
		},
		{
			"_id": "6964d667cd4edc66431a4970",
			"product_name": "demo",
			"product_description": "demo detail",
			"stock": 10,
			"price": 250,
			"discount_price": null,
			"product_visibility": false,
			"mainImage": "http://localhost:3000/uploads/1768216167503-e1f03051-6964-4375-981a-4c2ceeddbf71.png",
			"subImages": [],
			"createdAt": "2026-01-12T11:09:27.507Z",
			"updatedAt": "2026-01-12T11:09:27.507Z"
		},
		{
			"_id": "6964d66acd4edc66431a4972",
			"product_name": "demo",
			"product_description": "demo detail",
			"stock": 10,
			"price": 250,
			"discount_price": null,
			"product_visibility": false,
			"mainImage": "http://localhost:3000/uploads/1768216170831-e1f03051-6964-4375-981a-4c2ceeddbf71.png",
			"subImages": [],
			"createdAt": "2026-01-12T11:09:30.842Z",
			"updatedAt": "2026-01-12T11:09:30.842Z"
		},
		{
			"_id": "6964d677cd4edc66431a4974",
			"product_description": "",
			"stock": 25,
			"price": 250,
			"discount_price": 10,
			"product_visibility": true,
			"mainImage": "http://localhost:3000/uploads/1768216183923-scaled_16111.png",
			"subImages": [
				"http://localhost:3000/uploads/1768216183940-Gemini_Generated_Image_h7orioh7orioh7or.png",
				"http://localhost:3000/uploads/1768216183952-signature_pen.png"
			],
			"createdAt": "2026-01-12T11:09:43.957Z",
			"updatedAt": "2026-01-12T11:09:43.957Z"
		},
		{
			"_id": "6964d677cd4edc66431a4976",
			"product_description": "",
			"stock": 25,
			"price": 250,
			"discount_price": 10,
			"product_visibility": true,
			"mainImage": "http://localhost:3000/uploads/1768216183947-scaled_16111.png",
			"subImages": [
				"http://localhost:3000/uploads/1768216183990-Gemini_Generated_Image_h7orioh7orioh7or.png",
				"http://localhost:3000/uploads/1768216183995-signature_pen.png"
			],
			"createdAt": "2026-01-12T11:09:43.999Z",
			"updatedAt": "2026-01-12T11:09:43.999Z"
		}
	]
}*/