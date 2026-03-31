

class ErrorModel {
  String? status;
  String? message;
  String? error;

  ErrorModel({this.status, this.message, this.error});

  ErrorModel.fromJson(Map<String, dynamic> json) {
    status = json['status'] ?? "";
    message = json['message'] ?? "";
    error = json['error'] ?? "";
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "message": message,
      "error": error,
    };
  }
}