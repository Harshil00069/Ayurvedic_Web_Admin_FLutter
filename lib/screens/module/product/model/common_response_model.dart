class CommonResponseModel {
  CommonResponseModel({
    required this.status,
    required this.success,
    required this.message,
  });

  final int status;
  final bool success;
  final String message;

  factory CommonResponseModel.fromJson(Map<String, dynamic> json){
    return CommonResponseModel(
      status: json["status"] ?? 0,
      success: json["success"] ?? false,
      message: json["message"] ?? "",
    );
  }

}

/*
{
	"status": 0,
	"success": false,
	"message": "Product not found"
}*/