class LoginRequestModel {
  final String mobile;
  final String ccode;
  final String deviceId;
  final String fcmToken;
  final String geo;

  LoginRequestModel({
    required this.mobile,
    required this.ccode,
    required this.deviceId,
    required this.fcmToken,
    required this.geo,
  });

  factory LoginRequestModel.fromJson(Map<String, dynamic> json) {
    return LoginRequestModel(
      mobile: json['mobile'] ?? '',
      ccode: json['ccode'] ?? '',
      deviceId: json['device_id'] ?? '',
      fcmToken: json['fcm_token'] ?? '',
      geo: json['geo'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mobile': mobile,
      'ccode': ccode,
      'device_id': deviceId,
      'fcm_token': fcmToken, // ✅ FIXED
      'geo': geo,
    };
  }
}


class LoginResponseModel {
  String? status;
  String? otp;
  String? message;
  String? action;

  LoginResponseModel({
    this.status,
    this.otp,
    this.message,
    this.action,
  });

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    otp = json['otp'];
    message = json['message'];
    action = json['action'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['status'] = status;
    data['otp'] = otp;
    data['message'] = message;
    data['action'] = action;
    return data;
  }
}


