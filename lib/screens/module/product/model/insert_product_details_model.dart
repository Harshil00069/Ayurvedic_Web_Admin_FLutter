class InsertProductDetailsModel {
  InsertProductDetailsModel({
    required this.status,
    required this.message,
  });

  final int status;
  final String message;

  factory InsertProductDetailsModel.fromJson(Map<String, dynamic> json){
    return InsertProductDetailsModel(
      status: json["status"] ?? 0,
      message: json["message"] ?? "",
    );
  }

}

